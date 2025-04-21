import { cn } from "../../utils/cn"

function Command(props) {
  const { className, ...rest } = props;
  return {
    className: cn(
      "flex h-full w-full flex-col overflow-hidden rounded-md bg-popover text-popover-foreground",
      className
    ),
    ...rest
  };
}

function CommandInput(props) {
  const { className, ...rest } = props;
  const iconSvg = '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" className="h-4 w-4"><circle cx="11" cy="11" r="8" /><path d="m21 21-4.3-4.3" /></svg>';
  
  return {
    className: cn(
      "flex h-11 w-full rounded-md bg-transparent py-3 text-sm outline-none placeholder:text-muted-foreground disabled:cursor-not-allowed disabled:opacity-50",
      className
    ),
    icon: iconSvg,
    ...rest
  };
}

function CommandList(props) {
  const { className, ...rest } = props;
  return {
    className: cn("max-h-[300px] overflow-y-auto overflow-x-hidden", className),
    ...rest
  };
}

function CommandEmpty(props) {
  const { className, ...rest } = props;
  return {
    className: cn("py-6 text-center text-sm", className),
    ...rest
  };
}

function CommandGroup(props) {
  const { className, ...rest } = props;
  return {
    className: cn(
      "overflow-hidden p-1 text-foreground",
      className
    ),
    ...rest
  };
}

function CommandSeparator(props) {
  const { className, ...rest } = props;
  return {
    className: cn("-mx-1 h-px bg-border", className),
    ...rest
  };
}

function CommandItem(props) {
  const { className, ...rest } = props;
  return {
    className: cn(
      "relative flex cursor-default select-none items-center rounded-sm px-2 py-1.5 text-sm outline-none aria-selected:bg-accent aria-selected:text-accent-foreground data-[disabled]:pointer-events-none data-[disabled]:opacity-50 hover:bg-accent hover:text-accent-foreground",
      className
    ),
    ...rest
  };
}

export {
  Command,
  CommandInput,
  CommandList,
  CommandEmpty,
  CommandGroup,
  CommandItem,
  CommandSeparator,
}