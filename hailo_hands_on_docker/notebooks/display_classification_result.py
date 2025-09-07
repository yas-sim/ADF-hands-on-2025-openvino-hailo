import numpy as np

def read_class_labels(file_name:str):
    with open(file_name, 'rt') as f:
        cls_labels = [ item.rstrip('\n').split(' ', 1)[1:][0] for item in f.readlines()]
    return cls_labels

def display_result(pred : np.ndarray | list[float], top_n:int=10) -> None:
    labels = read_class_labels('synset_words.txt')
    labels.append('---')   # Safe guard
    if isinstance(pred, list):
        pred = np.array(list)
    cls_idx = np.argsort(pred)[::-1]
    for rank, idx in enumerate(cls_idx[:top_n]):
        print(f'{rank + 1:2} : {idx + 1:4} {pred[idx]:4.1f} {labels[idx + 1]}')
