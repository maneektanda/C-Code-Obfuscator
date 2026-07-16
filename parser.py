from tree_sitter import Parser, Language, Node
import tree_sitter_c


language = Language(tree_sitter_c.language())
parser = Parser(language)

with open("test.c", "rb") as file:
    source_code = file.read()

# print(type(source_code))
# print(source_code)

tree = parser.parse(source_code)

root = tree.root_node

# print(tree.root_node.type)
# print(tree.root_node.children)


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


def tree_traversal(node: Node) -> None:
    if node.children:
        for child in node.children:
            tree_traversal(child)
        # for child in node.children:
        #     tree_traversal(child)
    else:
        path = node.type
        parent = node.parent
        while parent:
            path = parent.type + " -> " + path
            parent = parent.parent
        print(path)
        
        
tree_traversal(root)