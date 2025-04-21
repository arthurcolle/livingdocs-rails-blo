import { cn } from "../../utils/cn"

function Avatar(props) {
  const { className, ...rest } = props;
  return {
    className: cn("relative flex h-10 w-10 shrink-0 overflow-hidden rounded-full", className),
    ...rest
  };
}

function AvatarImage(props) {
  const { className, src, alt = "", ...rest } = props;
  return {
    className: cn("aspect-square h-full w-full", className),
    src,
    alt,
    ...rest
  };
}

function AvatarFallback(props) {
  const { className, ...rest } = props;
  return {
    className: cn(
      "flex h-full w-full items-center justify-center rounded-full bg-muted",
      className
    ),
    ...rest
  };
}

export { Avatar, AvatarImage, AvatarFallback }