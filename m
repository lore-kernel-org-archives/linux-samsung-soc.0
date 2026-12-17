Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797547084;
	b=kCrGJtONhs529FpEwL8a7WjeSmloSh2l8Ye/ULAKDp16Ms40angizPSmisGIAxt1QFnW
	 g/GkjHJi/o0PMy9RBR2SLI1qXsbkziYa5wYB3eBOD46kwIsjcXWuNJRH0m59TQSMUZn4v
	 06onhv/jS1vuj9xTMlY+18p8C7A9fxkKAWYfdx4gA7MdNTtdHTtgL5c/+kzmXxrrlUVHx
	 Bwei10YUaCSgrMDtruOSQqTYoJgNI0MG6LAj2Ac0H9tTYIzukTd9bE4dt9bhyNzF2qnjF
	 CjXVAyg9LYudYu1hW6WvfHJCF0VZe1dZSrDr/dVJ+EjGsg+apdB6J1xnehtHNryWCiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FikX3Oeq1JmS95eltl1x6d57o73VkUCs1OGOVisUank=;
	b=VS1PchZC9jbIjBmjrwpILiJwzucFiozsvrzqgEMH1KLa/0CRq6NuDGrjmC5MkgAE0n/h
	 5jJ0wAC95or+JZ/tjbCJotcgT4otOs9P5RJIM2g4cVR1rA8wDEG63g3a3likom/PRPZM2
	 1GIhvQ7uzWw/0KLTtfNLy177srBiJbNJb84LL+QF+kSraRFnfTErP/zuPkiOpK5eA/3JH
	 ArUzGECviVWbwc1iagz9Vn+V64+g+Ldlf8lb2aoADdUSt5ZNvLh2iq8A5XUhx58ud2mDL
	 9g75nLT10Xb9YH6bE9+riY6ouhgGxfiWOhWYIIheUn+jJVmCoSUlGeR2CiTTGcf08nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="j0o/UeaV";
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54576606A32C
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 22:38:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54576606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=j0o/UeaV
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5336a723adso193440966b.2
        for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 14:38:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797547083; x=1798151883; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FikX3Oeq1JmS95eltl1x6d57o73VkUCs1OGOVisUank=;
        b=j0o/UeaVgWp3KQ6sMs1dQY0M1+WNuk/d+GavfU3anCCIPBQxRmfZWhbZn07gs8BPW8
         72LJmrNGstrJfJAfu+tlusRJ0JV3xFYnfxxWZB7lQQFff3HIYmua+2FyklVsZKQZ6SsJ
         viRrbJi/PTechYIChGHRX6ep5k18yf6mm7VqA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797547083; x=1798151883;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FikX3Oeq1JmS95eltl1x6d57o73VkUCs1OGOVisUank=;
        b=q6Ie1ReTjDCY8x2ss9BRbHITJQXFnTdd2esOAGUrlMTEAdkeOLvw6XiHwzN0bTtMOZ
         QKc8ZzWU3aaZB8Ar9roJIuSjHCY9rP0mjCZY1Jq/ktO1OuUh81EHdGYFgusb9cwVxeaU
         AWFJM8ZJ/kmrnImnw4EVOtgbJVaiKOvV5SLTUzTVtBOw3v6S2VJuON1CgvU7xesXkCpd
         r5GUMLttWNejdQ4rF5TbLWLRIJ15fdf0W2ZWtqzISYO0UJ/RgGWLtQrn6W2X38TpFjuP
         m9uPk4lMb5v890nircMqetYmAXurmFu99X8SyDEI9e85nJlKIsPpprD1+Hyk1TmWbrAw
         Nixw==
X-Forwarded-Encrypted: i=1; AL+hErFohFzzXenMBvwbL6z6QOy/Zm0EIX/oN/ua0BY/6nH2Dz6ndKXfqpM7IS7OKj9moaeLzJHj0Yvzbqk/sUrkFXDwlw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFTUvhlBIIvVKWr8Cvwq8QV2TQ/2LhZUWbWT6PrVOuj0LgHZVay
	jx5EQmMRSFXAE8EnXoRg5DRzMhpo+IFus00Xg/FKELeH13usGlsMB46Tg/81sCZ0h1uOYzmBSV/
	ij/5BTg==
X-Gm-Gg: AZFdTZcxfwHfcKyc94gDK2L9LvRW8fNX4KVe/uEY1EhcNXJ6PLEHPIv+wWHt7RgtKva
	vqeTdCFnUaM9ujIfxXDv28Id73sSCuoH+tZdMPMof7xBE9TmKIPA1J2DEc/IUZVFhO5O0xMiPZF
	wMoFfbWwFM+YZV4fl9Rs4TyqrEHKtLeGd85xbxlPyjwY1fa3n0elOyrHypVw/CW1EpGVvoc2TBr
	4C9jPiMCdOaveboI3uqwmcn/JgSUic56y9f+Ujmw4vtAU15daiDELb/SXoPqKu1GKYY2nw3PqJ+
	16lwXFYhCEqJj9NfUHB/qyeduIXOY6SXXr0riAw2vbXrOrabsfA1NTKzFzgs/iidL0KlkWJsTmP
	yf6lLQjyVPvTHeL+rGVCjpU+ekmmMTFnLq9aHX1m9p/FBHuN9VZCwzAk3g8rODJ8MWmcllV9/Sg
	bYoaGqr8JXn9EHQt3YcIpuC6yZO/rSicp70oFj53eRRgJ244Rek3XGdnOw0J6qC9SEoPfpNmpUZ
	F7JjlmfusECNrBX80L6dPTmxavau0i2tn5fFQfQ0tOlKEZ9qn+os3WD2P8OVF7ctw9KracI69Ec
	TU2qvzkYStPtVFdKMef8LXoYStuEFpeTYbjbuPEul2IVZds8Fcp1STDko/31+oE+NgK3eATkvhP
	sqTq7pIk/Nk8jVg==
X-Received: by 2002:a17:907:960b:b0:c55:f461:21f0 with SMTP id a640c23a62f3a-c56a36fb71bmr229606466b.30.1797547082625;
        Thu, 17 Dec 2026 14:38:02 -0800 (PST)
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com. [209.85.221.45])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb2c0bsm214088066b.45.2026.12.17.14.38.01
        for <linux-samsung-soc@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 14:38:01 -0800 (PST)
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ebf0a48c3aso742778f8f.0
        for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 14:38:01 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEudWZ+N7vk0aHXa7dlH7jKKWA4k1wc22BoSmDon2GL4fl+L8ZYeM+Sznit6FOO83PM0errEa5hes3NmtKZWZJnBA==@vger.kernel.org
X-Received: by 2002:a05:6000:25c3:b0:4a8:2fb7:e610 with SMTP id
 ffacd0b85a97d-4ec1a8836c8mr5980530f8f.2.1797547080586; Thu, 17 Dec 2026
 14:38:00 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216094143.440240-1-vamshigajjela@google.com>
 <20261216094143.440240-2-vamshigajjela@google.com> <179749153113.21796.693056214841981390.b4-reply@b4>
In-Reply-To: <179749153113.21796.693056214841981390.b4-reply@b4>
From: Doug Anderson <dianders@chromium.org>
Date: Thu, 17 Dec 2026 14:37:48 -0800
X-Gmail-Original-Message-ID: <CAD=FV=XznyxsoqR94bed+=egnW_30YajRz+zvOnDCc39o5zdOQ@mail.gmail.com>
X-Gm-Features: Aa3M54qvzEtlfeUO8Zq8eWEzN-WHJjOeNJ05YmfwbbJxsxsXSAio_oCwknzp9-4
Message-ID: <CAD=FV=XznyxsoqR94bed+=egnW_30YajRz+zvOnDCc39o5zdOQ@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] dt-bindings: spmi: Add Google LGA SPMI controller
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Vamshi Gajjela <vamshigajjela@google.com>, Stephen Boyd <sboyd@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Peter Griffin <peter.griffin@linaro.org>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Jim Wylder <jwylder@google.com>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, google-soc@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Wed, Dec 16, 2026 at 11:12=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.o=
rg> wrote:
>
> On 2026-12-16 15:11 +0530, Vamshi Gajjela wrote:
> > Document the device tree bindings for the SmartDV Technologies MIPI SPM=
I
> > master controller integrated in Google Tensor SoCs starting with the G5
> > generation (codename: laguna, canonically written as "lga").
> >
> > Signed-off-by: Vamshi Gajjela <vamshigajjela@google.com>
> > ---
> > Changes in v3 (dropped Krzysztof's Reviewed-by for re-review):
> > - Make "resets" optional (not required): Tensor G5 has two instances of
> >   this controller IP: one exposes a reset line to the AP, while the
> >   other has its reset managed internally by firmware. In v2 I had focus=
ed
> >   on the AP-reset-exposed instance when marking "resets" required.
> > - Add optional "interrupts" and "power-domains" properties.
>
> Please send complete bindings, not partial ones which receive review
> being later dropped.

FWIW, I think that's what he's already done here in v3. When I
reviewed v2 I noticed that the bindings _weren't_ completely
describing the hardware, which is why I requested that Vamshi add the
extra bits to v3. In response to v2 [1], I already mentioned to Vamshi
that "the DT should describe the hardware."

I assume your comment is to ensure Vamshi keeps this in mind for
future bindings, not that you noticed anything specific wrong with
this binding.

As far as I can tell, v3 looks good. Thus, I'm OK with:

Reviewed-by: Douglas Anderson <dianders@chromium.org>


[1] https://lore.kernel.org/r/CAD=3DFV=3DVLjPe1U_6LOtxZO=3DZkc0sRHH+28PgYVq=
yCGckEJ=3DnAtQ@mail.gmail.com/
