Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883400;
	b=SFQPXarsvWGHqEvKrMNjVeGxpk6DAAswoY4pTG0QPyGuZHNgBKoCsM8WtBRCrUdV4J1v
	 K3DlH04o3dHZlZB8wl+RziYa9sINQ3/a4mQ/XlJwdt7s3H3T6lKcbkTGUeYFVm6D5M83s
	 eRDUwHxkNLRGx0hPGz0CkbKkm2MdspY5g4ix/Mf0D5G/qKSqgolpCsHTWudMIP7PUPbek
	 iig+PENDWYa7rK3jNnKkzU9fj9CYU7F+bCvwe279oeos4YFEIRZ1CRwK0cxEJ60vPCuWc
	 a6qNgjMAVV0LNGmKNlaNBf/cBYdTklKyf05gtHzOTzd/A4daMgwijiB0liZu9dEH/wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=kBmZdU9047OoGgRA/0T1CckJOEk4m6eEOC1ol+iS3Ng=;
	b=rzKqoWn1Pzp9LgrgkF26MyuVAlnv4/rTezwqtNARB//lT4IRM2AzdJ3D8h4B4nN7gGbH
	 fmh7biEaNueqYRr77bO/aoGjaDJ+PcNDv/exGIN1zG+2acJXA48HBJyAYYwa3wc5jq6cT
	 ZUJCW58QZafC/6fDz8q82chA9PR/9ZKF3VHIAbyPPoWs1UfFf6PizOXFEln5CJG1xA08D
	 C81NN07n3lWhrCRIPlnlT7MfgSXDFZ2iB/QIiRWcasHvYOgXbqv8c7oHIl2tMKhxJRHsT
	 07kZUgPQcjeiJNlcx8f9rIAaToLpP/fyJIdHVcYASQ1+qXXteA8Br9zkbIHrjWKBNuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=fgJujrWg;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC728606A334
	for <linux-samsung-soc@vger.kernel.org>; Mon, 21 Dec 2026 20:03:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC728606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=fgJujrWg
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a2a394335so109990eec.1
        for <linux-samsung-soc@vger.kernel.org>; Mon, 21 Dec 2026 12:03:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797883399; x=1798488199; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kBmZdU9047OoGgRA/0T1CckJOEk4m6eEOC1ol+iS3Ng=;
        b=fgJujrWggp6pKePbAMz+1zr5AfpqfjrRG8DeSqMTUZ4XR0GUoePyybj+Ck3QDHSmjI
         4539P/Gp7Oj64TM4INHohT3TV2XNprsSHj+u+qferBoFh+LriqttcGactBp5DXjLoZdH
         M8oWzoyhnjfNh1UA97s+uTO+CTY6eS+NoACUg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797883399; x=1798488199;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kBmZdU9047OoGgRA/0T1CckJOEk4m6eEOC1ol+iS3Ng=;
        b=ZPeZZxdYEaB68d8ZUlOxUUT/E3z0iQCUtL6tv6kFgFqv247yhoE05Lv7AW93w1uTdQ
         TZ0fSjPJA2jj7sbDBc2W1AxZ+xPgMu+dZ7umB/hM8TP4LTqhY2YQg0HuX3zSfPXNUFWX
         WA1cvuOW5EYPUVq57/6jdrdwFnGVi83MAoQ5nKiPpJIgpvYk5WafUzYOmdzczckIbkNC
         z0Szf2wGyfNWwV04/VAQTFRBf0O6a7r3q1bGxK6CQ6rdKmwQ9jNGc8SINl+7n8N0jSe2
         HVlp5dYQ3YrDIf0urnyzzXrMwFcin1NDi0r176k1WT+/wf8KDriuQ0hOvnAUYVYLvNqM
         3h2w==
X-Forwarded-Encrypted: i=1; AL+hErETpQ5bSS1CGVHyHBgGVxPfaUyCgDa2so2m0YMNL/jjNuW1Zwqx5g9JU4aLyKUgl3myxbO6xvLgBIU1TkCJKkboCQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHwMxjeKvznI63QNGL5jjwAMCiT+bqfBSwITP9YQ5oWT9R+HL9i
	EvbXj6Rdbol7UQU7LTJIuk2uUD4g0fxW3wW0SdzjoUytG5uOu2Yrgkv6KRWJq5VEpA==
X-Gm-Gg: AZFdTZfJI2Y43PVekR9ijNaBVOA4Aegnnt9oItRsCcripIQ5zr6dZ68kgvwL15/EEDK
	asai5jCMIWy/MMwbsaJ1snhGphWNQ4u0oBMLR5KRJhVIWaDBCXxMh5M+FS7uqXSJHUkXmj97Lc7
	bibdjnYJawj/5OaTFDHb0+bwY6pQhKsluutWeTVuSRdTKW3HtWLAwq1ktH59gIkfBLebFOLnww1
	rOrj03tzw3pnZhlykXXI+zme8znnxcFnmv8SRE2+nDnCFROzMPfuqpQ7dLgqrUHs61jqlQ103Zr
	p9232TcTThCEz+hwQOzUsIq5fJqNs7rnALaUHlyo1JeS9S4WKQmlblN8gu9+tnR42PcCwNXz11i
	CM5JB0yWEwcK1DJU7asN5KDFKvxBis5H6XPHlYa9MfQl+bbU+ZwmbTXeH2XHSNSIfBEmOAKh/1L
	Yh2FKTRnP4l1bItIFmp4FeAP5Y2ARvrcEeERW/T4YSwJzRmmw2GvA1wOgY7hindJQofevqy+Kf/
	+1P6ly2WsVMPt8SKXLTTw4Fb5ubTx5pWU6eUDqehtttPcmSR6KXrZyMM0cL9P1GtA+jwu1FrClb
	W/192cwaEovM3yk+enuabqtRZ3C+SAd+3FmdBtAbt+/xFve3jCoWNaX806p0nJeqOjHrzNKfC+s
	yj9yXW7DaFcE8Eg==
X-Received: by 2002:a05:7301:2f8a:b0:38a:3cd6:10ee with SMTP id 5a478bee46e88-38a99fedb33mr11324403eec.4.1797883398717;
        Mon, 21 Dec 2026 12:03:18 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:9164:bb6f:9ecf:a6e8])
        by smtp.gmail.com with UTF8SMTPSA id 5a478bee46e88-38a9a338226sm26947280eec.14.2026.12.21.12.03.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 12:03:18 -0800 (PST)
Date: Mon, 21 Dec 2026 12:03:16 -0800
From: Brian Norris <briannorris@chromium.org>
To: Peter Griffin <peter.griffin@linaro.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	=?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Douglas Anderson <dianders@chromium.org>,
	Juan Yescas <jyescas@google.com>, kernel-team@android.com,
	google-soc@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] MAINTAINERS: Split Google Tensor SoC entry for Exynos
 and Google silicon
Message-ID: <aymGBFZIUk5iR_0H@google.com>
References: <20261221-tensor-maintainers-split-v1-1-c54132ed14a1@linaro.org>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261221-tensor-maintainers-split-v1-1-c54132ed14a1@linaro.org>

On Mon, Dec 21, 2026 at 11:53:47AM +0000, Peter Griffin wrote:
> The first four Google Tensor SoC generations (G1-G4, such as gs101) are
> derivatives of Samsung Exynos SoCs enabled via ARCH_EXYNOS, with device
> trees under arch/arm64/boot/dts/exynos/google/ and patches reviewed on
> linux-samsung-soc@vger.kernel.org.
> 
> Starting with Tensor G5 (Laguna / lga), Google Tensor SoCs are
> Google-designed under ARCH_GOOGLE with no Samsung Exynos commonality.
> Keeping both families under a single entry causes Laguna patches to be
> CC'd to linux-samsung-soc@vger.kernel.org unnecessarily.
> 
> Split the entry into two sections:
> - GOOGLE TENSOR (EXYNOS) SoC SUPPORT for gs101 and Exynos-based Tensor
>   SoCs, keeping linux-samsung-soc@vger.kernel.org, the Pixel 6 IRC
>   channel, and narrowing its keyword match to (?i:gs101).
> - GOOGLE TENSOR SoC SUPPORT for Google-designed Tensor SoCs (G5+ /
>   Laguna), routing patches to google-soc@lists.linux.dev instead of
>   linux-samsung-soc@vger.kernel.org and adding a google,lga keyword
>   match alongside [gG]oogle.?[tT]ensor.
> 
> While at it, add the previously unlisted arm/google.yaml binding to
> both entries, add nvmem/google,gs101-otp.yaml to the Exynos entry, and
> fix the C:/P: and F: entry ordering.
> 
> Signed-off-by: Peter Griffin <peter.griffin@linaro.org>
> ---
> Hi folks,
> 
> Now that we have a dedicated google-soc mailing list, split out the
> entries for Tensor SoCs into Exynos-based and Google-based. This is a
> follow up to André's patch [1].
> 
> @Krzysztof Can you take this patch via the Samsung SoC tree?

FYI, these conflicting MAINTAINERS updates are queued in the mailbox
tree.

e7608bb0de6f dt-bindings: mailbox: Add Google Laguna MailBox Array
d672166c3fc3 mailbox: goog-mba: Introduce the goog-mba mailbox driver

Not sure if you intend to resolve such things before they hit Linus.

> [1] https://lore.kernel.org/lkml/20261218-google-soc-list-v1-1-1f8ecc79dc45@linaro.org/
> ---
>  MAINTAINERS | 30 ++++++++++++++++++++++--------
>  1 file changed, 22 insertions(+), 8 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 006c0f8075d1..edf82c16944c 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -11594,28 +11594,42 @@ S:	Maintained
>  F:	Documentation/networking/device_drivers/ethernet/google/gve.rst
>  F:	drivers/net/ethernet/google
>  
> -GOOGLE TENSOR SoC SUPPORT
> +GOOGLE TENSOR (EXYNOS) SoC SUPPORT
>  M:	Peter Griffin <peter.griffin@linaro.org>
>  R:	André Draszik <andre.draszik@linaro.org>
>  R:	Tudor Ambarus <tudor.ambarus@linaro.org>
>  L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
>  L:	linux-samsung-soc@vger.kernel.org

Do we want *only* linux-samsung-soc@ here? Personally, I figured
google-soc@ would be a useful target for all Tensor patches, both Exynos
and Google silicon. (I was only concerned about the converse --
polluting linux-samsung-soc@ with non-Samsung work.)

Not a blocking concern / do whatever y'all think best.

>  S:	Maintained
> -P:	Documentation/process/maintainer-soc-clean-dts.rst
>  C:	irc://irc.oftc.net/pixel6-kernel-dev
> +P:	Documentation/process/maintainer-soc-clean-dts.rst
> +F:	Documentation/devicetree/bindings/arm/google.yaml
>  F:	Documentation/devicetree/bindings/clock/google,gs101-clock.yaml
> -F:	Documentation/devicetree/bindings/phy/google,lga-usb-phy.yaml
> +F:	Documentation/devicetree/bindings/nvmem/google,gs101-otp.yaml
>  F:	Documentation/devicetree/bindings/soc/google/google,gs101-pmu-intr-gen.yaml
> -F:	Documentation/devicetree/bindings/usb/google,lga-dwc3.yaml
>  F:	arch/arm64/boot/dts/exynos/google/
> -F:	arch/arm64/boot/dts/google/
>  F:	drivers/clk/samsung/clk-gs101.c
> -F:	drivers/phy/phy-google-usb.c
> -F:	drivers/soc/samsung/gs101-pmu.c
>  F:	drivers/phy/samsung/phy-gs101-ufs.c
> -F:	drivers/usb/dwc3/dwc3-google.c
> +F:	drivers/soc/samsung/gs101-pmu.c
>  F:	include/dt-bindings/clock/google,gs101*
> +K:	(?i:gs101)
> +
> +GOOGLE TENSOR SoC SUPPORT
> +M:	Peter Griffin <peter.griffin@linaro.org>
> +R:	André Draszik <andre.draszik@linaro.org>
> +R:	Tudor Ambarus <tudor.ambarus@linaro.org>
> +L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
> +L:	google-soc@lists.linux.dev
> +S:	Maintained
> +P:	Documentation/process/maintainer-soc-clean-dts.rst
> +F:	Documentation/devicetree/bindings/arm/google.yaml
> +F:	Documentation/devicetree/bindings/phy/google,lga-usb-phy.yaml
> +F:	Documentation/devicetree/bindings/usb/google,lga-dwc3.yaml
> +F:	arch/arm64/boot/dts/google/
> +F:	drivers/phy/phy-google-usb.c
> +F:	drivers/usb/dwc3/dwc3-google.c
>  K:	[gG]oogle.?[tT]ensor
> +K:	google,lga

Got a T: (tree) for this?

Brian

>  
>  GPD FAN DRIVER
>  M:	Cryolitia PukNgae <cryolitia@uniontech.com>
> 
> ---
> base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
> change-id: 20261221-tensor-maintainers-split-7f58f28b0d53
> 
> Best regards,
> --  
> Peter Griffin <peter.griffin@linaro.org>
> 
