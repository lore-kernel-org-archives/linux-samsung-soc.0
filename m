Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611796;
	b=ZiMkeSQre7nqknG72gOhE574Aym7Znj5geEb1LLEV9ZRLgvrWucksHx8g5LK26eLGkmr
	 SqVeyy/6XDNSRQfTzKjyhxpSDJSnw+Vnz7hRTQf+BzRgMuVzOIqpuPEJGxfdAYensmzmo
	 /gFeGAEuZDjE5EAG4UT63EKk9vNTRELrUU+9YnllxhrVZDOYcVfvrmMDTKIQl2l0Mu7If
	 25/54/W3JBeWpMZ57ObeumcfetVtaQYd3eWgSCrV51fHxJW4hxCl7gmAwNiv4n9PZ2Ui8
	 z8u745938pYKgvtSDGcf2uhdTtIMEDiiCUQlGS1yckuIDfSyFt7uVUvztbkyup9UW3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mNCDA2L7hb45ce5pydiGAsLaz0LTMKMJNAljZfBGIQk=;
	b=Nl11hmXnqez7ZC+Y8rnd+ZPMSF1xlCjkJwgDfJnY2/0wHiroWtwHoO2S5aqdujHX1QDG
	 j8B6clPSTfu48Z85uIkk1UXysKHJ2i/SdcDi4PhdiBnP7KA6xCDR0WThW77a0GXptYcHa
	 5ijY0C23nl0R9HwT/29skbLygAgszqHXnAOmaUlRPEbu/7rRfiaRmOghnSZA8RwHayhlz
	 qHjWqRBEUJhnLioPNnaLJbnN2oJqDZFtAMedF2M0fSnTYGWgMCk4S3H8MgYemwrD4VMOS
	 0MKl2s3w+hs+buTgQTECgF8cWI7SVBzF43+TTdAcHB7twYk3YSXlI45TniF8vmwevwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=b7W2lh5D;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93E51606A685
	for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 16:36:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93E51606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=b7W2lh5D
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5235be7be9so307491066b.2
        for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 08:36:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797611794; x=1798216594; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mNCDA2L7hb45ce5pydiGAsLaz0LTMKMJNAljZfBGIQk=;
        b=b7W2lh5D2euiF3QZiq/gGkjLLrgFgE+bd64VzYiInjkMC3ZszUVSi76xjVRvu9PEFB
         HDjTEuqaBQHWCYja/eGAO+QHqzwab7cRCwJli48i4NmsE2P4aCNyk9qTU6UJ7y9LMJ8x
         srZm+ouQAiZPuQACerXwprGiAPjOlSNbrBMEE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611794; x=1798216594;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mNCDA2L7hb45ce5pydiGAsLaz0LTMKMJNAljZfBGIQk=;
        b=eD6xUBHCqFVXsx3C0YWHW1A49Wy9vfK5CMuAjOmwPfblphOPAvheBcWMwg8WQXvgXz
         Ulcw38e7rgQxocl31dgCftJ1F68Mk2cK+J5rSRtc/HlSKBOkHGd1kGhtd1pAmDVP9cLp
         4uyQH5D2MzIjK+bc27xeyBG+zNsV9PTslWq0amtXUYNJvbOD2SyHJsfrcZoIVMH9c8Zv
         rP40H3VMGLtzHyRr6RtcvPFksHndYY04d6diliOZD5c1tqkuYL6xIHVxsv8V0R3tAbDQ
         8a2/vRlba7zYWW5/xtA7HoFnZLDcUjSBueHGgQmzbqldow3117Ijim7tcL4oeNhvFN+9
         RuJg==
X-Forwarded-Encrypted: i=1; AL+hErEnXu5cSzPHUsW2MqKcYPAcEnN+dYfXawOqfPXNf7SQgYTEqX+xdwxM31ftPifpi/glxp8L689RgRg8KBbDmrsm0w==@vger.kernel.org
X-Gm-Message-State: AB4q+uE4xRnZlxYY9aZEhuSeUlbo4x3iizUHCwOiXuoCEGIXfIjxAS87
	fOmYYfHPJ+UfUVcNbznVd0PrMu4ea5nDAsIJo46J5Oo8hE/2cTxw6YgpV/a1fM4iNY2Ib5nyJMB
	tIpWF3E4K
X-Gm-Gg: AZFdTZe8YUNlRGZvtZtcu1+rFvnx0rK+93qgIfOgqQ+Je45tYJNEPtCd3T4+eEiynv2
	kZWP/IfeN3HRur5Z1CUAyr6xbm2MMn8/m4UM2dw/kk80EjlvZN2TQYHkmc9Wpq7JDF3VeAmUoY8
	vGSzu5h8Ep31ccpL5zb9ijV+261en2cAAsawoZhp2gp66kZ1sRL3jk+zKc64S+c11sNHq9u32sx
	qxZcLOrmnKLfwtFioovhGZAOh6Mqpia6Jlb7XCJaFMXMCIWTFQZTYXLtkY7prv/j5sjEIjFfsOQ
	VjEf0wZrfxD7ILHhPeWNb13u9ZmHYFF+UguX6ikyI8XwRa1l/YJo0e/luUDalfF1y7D5Un1d/i4
	wGEplCUXUQShaWKMDwjRaoOnrNd2YzqEsql62NWrKuyBnotz754yfAVo9+CfbCHBDPmOSCGipXC
	U20SBzV9+nsZpgvoHvWJ/zsuwA6An+f3+LAJYCIorMw8u3uY4AcDKcRtZ1mpoehOHB/Stxg5U11
	MJ0HV2U3ZKMHfq5baKSeuKUe11Jpviwnn5pbaoDufFyOG7xXd4r/G0+ycwYPB9rNaAbe8g+XUeo
	zuDW2XbOGT0n03LN6MBBGceFelAtflhVLQPnO67ozBDvxg9bwbuhTtHmPVZNXTlJvGxPWLk6H9a
	w+p154hnqxbr7WQ==
X-Received: by 2002:a17:907:6611:b0:c55:8f4d:238a with SMTP id a640c23a62f3a-c56bfb6d884mr243078866b.20.1797611794020;
        Fri, 18 Dec 2026 08:36:34 -0800 (PST)
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com. [209.85.128.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e8fe36sm275298566b.25.2026.12.18.08.36.31
        for <linux-samsung-soc@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 08:36:32 -0800 (PST)
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so18324465e9.2
        for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 08:36:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG+kQSxzjj4mf1swa/h6Dfnkqsda8/YX/GnJWbclIgnFUoCfeA4dcG9ki8n96izJ3RpYs1L0xFsHGMs4tVT1thuBw==@vger.kernel.org
X-Received: by 2002:a05:600c:e554:b0:4bd:8835:d13e with SMTP id
 5b1f17b1804b1-4bda5f4d3acmr41274435e9.15.1797611790688; Fri, 18 Dec 2026
 08:36:30 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-google-soc-list-v1-1-1f8ecc79dc45@linaro.org>
In-Reply-To: <20261218-google-soc-list-v1-1-1f8ecc79dc45@linaro.org>
From: Doug Anderson <dianders@chromium.org>
Date: Fri, 18 Dec 2026 08:36:18 -0800
X-Gmail-Original-Message-ID: <CAD=FV=WOOWRmgxSyGGJ_BdOm85j2Bxw_+n6Ysg3GqUeiMzv3fA@mail.gmail.com>
X-Gm-Features: Aa3M54rDidljyQ5allNVfW8OEJ2_otKfaEAGtFIq2xc0b9ujq8jrUS8Yc94nQjw
Message-ID: <CAD=FV=WOOWRmgxSyGGJ_BdOm85j2Bxw_+n6Ysg3GqUeiMzv3fA@mail.gmail.com>
Subject: Re: [PATCH] MAINTAINERS: add google-soc mailing list
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Brian Norris <briannorris@chromium.org>, 
	Juan Yescas <jyescas@google.com>, kernel-team@android.com, google-soc@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Fri, Dec 18, 2026 at 7:46=E2=80=AFAM Andr=C3=A9 Draszik <andre.draszik@l=
inaro.org> wrote:
>
> A dedicated mailing list for Google Tensor SoC development is now
> available at google-soc@lists.linux.dev, archived at
> https://lore.kernel.org/google-soc.
>
> Add google-soc@lists.linux.dev to the GOOGLE TENSOR SoC SUPPORT entry
> alongside the existing lists.
>
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---
>  MAINTAINERS | 1 +
>  1 file changed, 1 insertion(+)

Reviewed-by: Douglas Anderson <dianders@chromium.org>
