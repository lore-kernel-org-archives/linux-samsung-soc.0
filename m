Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797630677;
	b=SAY4uosazoUMEPmJ9b5rorfRva43Duf+nicu+6bPB7sye785IIe/y2e7fI6M4kPlySLc
	 o5PrBjRI5vRiGI1uReTY7jU/a6d9l6LA8Tw2qaPxjyPYZwm4H3as9gq53BMdf4vp+bDno
	 8lZZhX7wVJEMw4C6IXvGk/ybwgPjXAgE5nzJTNbY0uTP5ieal1yB4Ic5S5U2LaengDP6s
	 AmtNthrsQ6q6rMV2ZYYhGU1QEHF2hjj8hqNh1xf+bldr/gcrlfBzGSmYUOBsJ95Yckagm
	 3bgpoEMqdZGOvp9vKkjZ2BK487h3g0rdQHtm01AHL86uSxFhaQYmr/yJpsRn48bO8Kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=giswN13Pz8P9y0+brYidVJOk3u3aJ8WPhoK7W8X/PD8=;
	b=MxikEwcdoMmolN4Zr0shEGJeHH6g8N8eerxb2UziffyE/ZSWUArIPBykfyoaLbBYUOUv
	 iaP0bWF3u8KmHSYqf9twF1rHzLLZbxm60gJbhgGuDD++QNdugewAiSPx/UJvT7Khsgtsa
	 3jMuo4qPGXPjR9hZP4vgS2clCaqn1v3CuXgcgng4QJ+Gui9WXuSdos6yhBMMGYNN3lsp0
	 ZdKAaCOs104PQWdbPZyPV/52cXWcn9IHdnJiP8RekJMSbytwJpxZ0Fi5jOL6F/pes48NH
	 WlQ7O2TGmaty8A/GVY9o4IUvT/BqzX5xrAMRBH3g05bdMHEl92in8CoY3vP7guZlIFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=nnrHzi4n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C9AB606A332
	for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 21:51:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C9AB606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=nnrHzi4n
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c56ac34384bso338922466b.0
        for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 13:51:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797630675; cv=none;
        d=google.com; s=arc-20260327;
        b=EnjsO3uW0pxJHkOwOhyx1C7u5pXi1pvTsk6DJuaA80AasM0hqiMy6jp7YdjMbUEhU2
         M4zqrHPbp7ijNbfdJNWWPSSQl3e/YV8AiXSVatI5BpE5SiKudsGeaPuQnV+cs7oUWn+y
         MGfwKjIKYuPbV9vln9tP4ClyXsJQ0kV4wU6APQz4ftIg/nT1HHXpImPQEfNMdxVTiEmV
         ONyoBDTVHI6nCru8Ztlwhai4PFS8zcoAYjP3DOmcuGnM1RKYgGS8LRhbTcKsPAMSk3sW
         X+p+RtoEV9+/UCi3RlrsWtTN6JBZW0au8v76NgVSuejh6FkoB+b30A76neodE62eUbNm
         V+4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=giswN13Pz8P9y0+brYidVJOk3u3aJ8WPhoK7W8X/PD8=;
        fh=LaHWIbC6lF/pIj2zWsmE3LhgDbdtPy7E+kQT1Tqe8VM=;
        b=d5M9EPOcQB2By0I8TmvdZmqOtl8THib0ZRIBR9w0z8UNEgd73ho9g7hvddzPxB8bq5
         vGG8BVqiPWQXrJU04i7ouaMnvHMfk6tTKjd3xS02+9GDGqCi6xdNZ3/c7LnoVIzD31x6
         9BHg9g/xWmaJWgnPoDmvuYuiye8j23+2wkgbdxIhWGmJSR4H8NkgzYvpJ4ZsNsWK1eD2
         5D33XNWSvvcnTjwgCFj0KFIA51S8iIYlkNkDtATxQbPLStQ6AxHxDbMKp73twq2yaCBI
         vnZKr6jCN8yiH7FlqYAxOw5WR5pVnN9MPmgbKVWDSAjfpUVpn1i5guphYVoP7BhX/ueC
         iLRw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797630675; x=1798235475; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=giswN13Pz8P9y0+brYidVJOk3u3aJ8WPhoK7W8X/PD8=;
        b=nnrHzi4nHXYAAfym903CrtHUQIzofmEJpkMCCIPxGre7kzE5oEXP0c4xKot1ivmci+
         Ogu2rF9SLf8J2tyCU4o2DtKI2cYmeftYMcLdLEt3crlwYFR4lUtHFIXI3XEy+7Fw8S/x
         ON3N/Waa8el8dfl1Y6Nz1BJJdM0z3slmabSk4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797630675; x=1798235475;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=giswN13Pz8P9y0+brYidVJOk3u3aJ8WPhoK7W8X/PD8=;
        b=CPQD0YwNVXLc8BBI1nSQFbfSf5WglNIjtQTzzqS+DNiv0vKCpK0FEBRNgB5C1IyrAG
         fWvTDmTsrOJsMej9g5hBRcwGt0cQkCaiftV8I7wSCmG7wHcUaO9cHnfKGsjzcprCLCnH
         xVH5BD/CkWASekdK3A/03rKn/+ekUSFSxYwqWQoLEdl5yuAl/bWoDPt5SvekxybIeUZC
         IeP8kzcOm8B25yh+AZWwIE65DhJy5+g5zqeGjsu9M1B8WM/ux07geKwDxyF3PkeDi7kQ
         1jGG/I73eeaV2pzFEe94gkE25nuE+Ej7U447sg0Uh+iLvXrgRADlnUi3gF/YtS1SWYWX
         /3kA==
X-Forwarded-Encrypted: i=1; AL+hErGFmMtysiH7FY+woR+wVAaKESQ7jNH3hGo6PsiOMJMIRGvcJ03+x8/v7Uzkzed9VT+Utoj8CVqjJBVeVaXhRWzC1Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uF65HEvmiLNTfvt/Y2hhophWG12eycAC6uDCPoR00UDXjzc5JxX
	Wbydcf8C9lAMsKabv3xMRQppnpgMu9EZ301+fI8Zw05eMRXZZdn3ynd3htddewZAncB0aQNE6Zc
	JyLElS4nC6UrsMzSCF/tYpgwb/rWewz/NmOjRjeu2
X-Gm-Gg: AZFdTZdz8wMXz791h4KcSAo0sUdjUkdX/tnEGIePM27U9A53S+89K88KUz4Yib8KOC/
	aI4XEuaOX+W4WmeFLxosujgAx4Af3iwmLsaLsiiuZo4/7McRaZf1WT2QEJJtWpXIsBkOiQKK2vm
	YuakNcKXF2wmE5gmG71SPewnzDE+cy3MYmsuuhwIgZXud1QGuQ9TTIHUVSzaQWAzcisEhKJLINV
	UQWZFGo6xNGyapNgFE7ee/2InJnyWwH3ZK6WtbTSf92+2JAt86L3g0HmH0OypJp6r44ZreMWLFL
	BX7KRe0sHVLg+z9P3fSkolUutjcIvIeo/XR03x1feW+vvonmjhr/6rSxJyVChkzL4AzzkLYbDmr
	ntsVGac/5L30yNGa1vs3N09opG8jeDWEFDwuWHO0eHi9Jo69lJvcDn3avW41YnVZb72dac++pAM
	y6yp0l7tIgzsvERoIEge8N9JsI1QnnpRb8K5uh4g==
X-Received: by 2002:a17:906:c106:b0:c55:a19e:e2b9 with SMTP id
 a640c23a62f3a-c56a35bce69mr456937066b.24.1797630675454; Fri, 18 Dec 2026
 13:51:15 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 21:51:13 +0000
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 08:38:25 -0800
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261113130858.RFC.v2.4.Idfb669fd6c518bc86e45d8555f159c0ec611a6f9@changeid>
References: <20261113210918.356261-1-dianders@chromium.org> <20261113130858.RFC.v2.4.Idfb669fd6c518bc86e45d8555f159c0ec611a6f9@changeid>
From: Simon Glass <sjg@chromium.org>
Date: Fri, 18 Dec 2026 21:51:13 +0000
X-Gm-Features: Aa3M54pYs2Wo9Lb8fBpi97R8VyOcL_yGBc5ydsXWpqojevc9Sc1ZEVamfxGo-Ps
Message-ID: <CAFLszTgqXhQwCWbj9pqtPJG6nm+fa8CVPH2-p-6UhBMS_cn1TQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2 4/5] arm64: dts: google: lga: Add lga.fitconfig FIT
 configuration file
To: dianders@chromium.org
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Julius Werner <jwerner@chromium.org>, Michal Simek <michal.simek@amd.com>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	Will Deacon <will@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org, 
	Saravana Kannan <saravanak@kernel.org>, Brian Norris <briannorris@chromium.org>, 
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Douglas,

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:
> arm64: dts: google: lga: Add lga.fitconfig FIT configuration file
>
> Add a FIT configuration file (`lga.fitconfig`) listing the Google Tensor
> G5 (LGA) Pixel 10 family boards (`lga-blazer.dtb`, `lga-frankel.dtb`,
> and `lga-mustang.dtb`) along with board and SoC ID/revision metadata in
> each configuration's `match-1` subnode [1], allowing the LGA FIT image
> to be built with:
>
>   make \
>     FIT_CONFIG=google/lga.fitconfig \
>     FIT_COMPRESSION=none \
>     FIT_FACTOR_DTBS=1 \
>     FDTFACTOR_ARGS="--strip-local-fixups --single-base-dtb" \
>     image.fit
>
> NOTE: At the moment, Pixel 10 doesn't directly boot from a FIT
> image. However, packaging scripts will be able to take an image as
> built above and convert it into a format that the bootloader can
> handle.
>
> [...]
>
>  arch/arm64/boot/dts/google/lga.fitconfig | 22 ++++++++++++++++++++++
>  1 file changed, 22 insertions(+)

>     make \
>       FIT_CONFIG=google/lga.fitconfig \
>       FIT_COMPRESSION=none \

Patch 3 says that fdtfactor handles compressed FDT nodes, so why is
FIT_COMPRESSION=none needed here? If the Pixel packaging scripts can't
cope with compressed images (the kernel or the overlays), please can
you say so in the commit message?

> diff --git a/arch/arm64/boot/dts/google/lga.fitconfig b/arch/arm64/boot/dts/google/lga.fitconfig
> @@ -0,0 +1,22 @@
> +[lga-blazer.dtb]
> +match-1/compatible = google,board-id
> +match-1/board-id = 0x070406
> +match-1/board-rev = 0x010000
> +match-1/soc-id = 0x0005
> +match-1/soc-rev = 0x010000

The match-node text in [1] leaves each scheme for the vendor that owns
the prefix to define and document. That covers the properties and
their encoding, how the bootloader compares them (exact match, mask,
minimum revision) and how the scheme combines with the configuration's
compatible string. As far as I can tell, 'google,board-id' is not
documented anywhere in this series, so the numbers are magic. It isn't
clear how 0x070406 breaks down, or whether board-rev = 0x010000
matches only that revision or that revision and later. That matters
when someone adds a new board or a second revision of one. Please can
you document the scheme, even if only as a comment block at the top of
this file? A short document elsewhere, linked from here, would also
work and would let other packaging tools rely on it.

Regards,
Simon
