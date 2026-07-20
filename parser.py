from tree_sitter import Parser, Language, Node
import tree_sitter_c

language = Language(tree_sitter_c.language())
parser = Parser(language)

with open("another_test.c", "rb") as file:
    source_code = file.read()

tree = parser.parse(source_code)
root = tree.root_node

# edits tuple represents (start_byte, end_byte, an integer for the identifier name)
edits: list[tuple[bytes, bytes, int]] = []

# identifiers dictionary represents keys of seen identifiers in byte form, and the corresponding new identifer integer
identifiers: dict[bytes, int] = {}
new_identifier: int = 0

def find_edits(node: Node) -> None:
    global new_identifier
    if node.type == "comment":
        edits.append((node.start_byte, node.end_byte, -1))

    elif node.type[-10:] == "identifier":
        if node.text in identifiers:
            edits.append((node.start_byte, node.end_byte, identifiers[node.text]))

        elif (node.parent.type[-10:] == "declarator") or (node.parent.type[-11:] == "declaration"):
            identifiers[node.text] = new_identifier
            new_identifier += 1
            edits.append((node.start_byte, node.end_byte, identifiers[node.text]))
    
    elif (node.type == "string_content") and (node.parent.parent.type == "argument_list"):
        edits.append((node.start_byte, node.end_byte, new_identifier))
        new_identifier += 1

    for child in node.children:
        find_edits(child)

def remove_from_source(start_byte: bytes, end_byte: bytes) -> None:
    global source_code
    source_code = source_code[:start_byte] + source_code[end_byte:]

def edit_source(start_byte: bytes, end_byte: bytes, new_identifier: str) -> None:
    # check if source code is in bytes form?
    # but also check to see how to insert name that is longer then previous name?
    # does everything after it get shuffled along or edited in place?
    global source_code
    source_code = source_code[:start_byte] + b"new_anonymous_identifier_" + str(new_identifier).encode("utf-8") + source_code[end_byte:]

        
find_edits(root)

edits.sort(reverse=True)

for start_byte, end_byte, new_identifier in edits:
    if new_identifier == -1:
        remove_from_source(start_byte, end_byte)
    else:
        # need to add letter before int, or do it above
        edit_source(start_byte, end_byte, new_identifier)
            

with open("output.c", "wb") as file:
    file.write(source_code)


# after file transform is done, do i need to rename the file?
# then need to start picking some test cases that succesfully transform
# run on the vm and get that up and running
# what models are successfully getting correct results (true/false negatives and positives)
# 




# def identifier_is_user_defined(node: Node) -> bool:
#     if node.text in identifiers:
#         return True
#     elif node.parent.type[-10:] == "declarator":
#         identifiers[node.text] = new_identifier
#         new_identifier += 1
#         return True
#     return False



# def tree_traversal(tree: Node) -> None:
#     for node in tree.root_node.children:
#         print(node.type)
#         if node.type == "function_definition":
#             for sub_node in node.children:
#                 print(sub_node.type)


# def tree_traversal(node: Node) -> None:
#     if node.children:
#         print("#### NODE CHILDREN BEGIN ####")
#         for child in node.children:
#             print(child.type)
#             tree_traversal(child)
#         print("#### NODE CHILDREN END ####")
#         # for child in node.children:
#         #     tree_traversal(child)
#     else:
#         print("#### NODE TEXT ####")
#         print(node.text)


# def tree_traversal(node: Node) -> None:
#     if node.children:
#         for child in node.children:
#             tree_traversal(child)
#         # for child in node.children:
#         #     tree_traversal(child)
#     else:
#         path = node.type
#         parent = node.parent
#         while parent:
#             path = parent.type + " -> " + path
#             parent = parent.parent
#         print(path)