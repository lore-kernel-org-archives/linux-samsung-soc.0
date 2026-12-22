Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.128
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955789;
	b=LP8I1qAzFQxrUjAPxIwTCSGx05KTZQhoKSiC9imTtCseP6+QAoIh13UUc3xwxLsXjB7N
	 EVLdi4sNFNqDaSwgpDLSLWN3r4J5QJYMXXGuE2kDTlTxyDpEQpjVyABMeoUSPsv231OS6
	 3KR3e7DJeXp1x4AQe4CJaXXox1id+Sk5KkDYXwl5104/rFUcLbDX80PRoEYS9RldxEphr
	 n4/BCZ4NKaU1XZgLBb8VPji4iRRum3AyU9b46m+X5xc9ydUadjlcQcdZ9mCxVG5Jx/hel
	 U+gMgkMTxgq5Yfua11/hpEZBDjBNyUu7CNWVgDCm/80Rul1dwWILhUmNJYF0oE5kiGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GG7C/90SNzrgCraVXq4WH2pQA1NzO5OM+Fm8AtWeDqw=;
	b=KJT4x4nKrtYXZ3QZkr00uW6ZporUtu0vqinL6pyjyjEhivnfYnTT7MfZFg12+Du4Qpr8
	 R5BD+jAPdVCFVevyF25giM7arHsvM+hX9sQia0CU+cSlk0NkWXJG1WY85B2iSMBdcedfZ
	 3C03cGD3moyj3GbSoPXskLb0/tb0JkJES4R8Cc7pK121r2DU+wlYHlqxxb0ANmf5Bt097
	 /8pj/coV+eZETi0GzHolImzIxXTWJxrD10QwxtJ1v9X2VsoywssQqwVDuby4d2XukTYFk
	 0sEJ3Rh6/NkEyPbA308yQZ35CeeEUP0uTi1/GNM+AYoJVRpRHsGqmwNreHG9VsRzx8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VH4kHn/e";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.128
Received: from mail-oo2-f0.google.com (mail-oo2-f0.google.com [74.125.231.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE206606A683
	for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 16:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE206606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VH4kHn/e
Received: by mail-oo2-f0.google.com with SMTP id 006d021491bc7-71b1c6cb11fso285656eaf.0
        for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 08:09:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955788; cv=none;
        d=google.com; s=arc-20260327;
        b=kOkiuM5gp+P++5rh2Vms9wYz4zUCwfzlHMNl9pUh/bDZPDjhthNgaR2gZx6uksr0w/
         3tvbvIjNlnnakQXVwbe3D1r1JIwnEUeNUBbwxYqTKn8itIu8yV0dZaPvPomqMQ4nRY93
         XkT9wS4fG87Gt+H46V90dmtAbFW8w1Dr9NYyuq9kdHgFd77IaF82f5CGN3cO1pxuKlKI
         HD1U8CAXZtY4Brp6SXln+H0T2rLa0dz81AQVUEs8zh6SqRdPlePjhqZNlnsXdM+r1t6h
         RD0IdqPGuhw38KJXMcKheP2hivXryu0oir8jFcBZUVrg+/8Ob0nSvcwX8Ilqe3OW0s/6
         mE2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=GG7C/90SNzrgCraVXq4WH2pQA1NzO5OM+Fm8AtWeDqw=;
        fh=cyW7LGbRqnWf+kUluDX1n21V2KNsQ2pxv7Rtyy23fw0=;
        b=lxXLiEI4kkIwOxAebiVVrpfeZjj0xDj0WmhaF8YkabHdVVf2TQcwqYlweSTj7n+Th9
         16NAlX8DNbt6TOv8Jr6QKfty3b+rK9XDxY+y4PwkNHZuqoVOxQDydUGi1qtg8l1QAj4O
         JyHyopAzzFVrf3yP2Aiig5BvGpNGmqYDRa8yrCfSIT3yCrUqPmIKCJBgT5l/5uhxIhpC
         Pg6a4U+ppeV+oAfRXwbss/LAmC/c/60H26eb0518LcC6FzX3P+3DCYqHylb7GpbLTlqR
         FTl2su1QG6fHQd7uLJF836qRx/Tvqb3pEO/ZE+94TkbEymTSq5k5uFdvMz2MMIulvP9K
         kOcA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955788; x=1798560588; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GG7C/90SNzrgCraVXq4WH2pQA1NzO5OM+Fm8AtWeDqw=;
        b=VH4kHn/exWryd0dCh/iMghGHMShcWDtiZDHbTdOAZ3tT1A5nj4QuScKSCknTG9pP32
         tRACO+iSnbxkWfK72UGqn6GxalBqFtSoh3FT6AE/30disksIrqgg0Mhk90rAMZJJKyVy
         KETBiqW/Y4zNUFneEcFHuHqn8514L9Wjz4a10TcUqRcH5ogEzoIIi6S4w+ELosRKiIrQ
         jFg0KVEMe3fkz8PHvlL6j4MWZtXeJ765GGUWNZVtCLNQr0KoHDLj+bLS9R2+LYT7r9Jy
         /Z1ojWnvmkQcaRweeYOrCfaRWEHxw/QLybE3uVMMQ3FH68ViCeImi7vPTvBedKZ/hI27
         ijvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955788; x=1798560588;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GG7C/90SNzrgCraVXq4WH2pQA1NzO5OM+Fm8AtWeDqw=;
        b=p5hdjrfnDJ4CLrYKwZYNXFUq/pK+y4TVb2g7bL1XxfSaGPv+z0y1/Biph+fES4PSKm
         vzl/CJILKEVhCJERisM29ruXt6IqmaOL8HRsNv1TqzsGAmX8rDNeq9NPV1X5+A4NlYRJ
         fMFZq1g6idYHrHwj+be1oijFkVnUuMoZTMhT01JNl9Pph5k8Q63cqozR784F+CnOJ4wj
         yje/cikrajXJwYJYKbd4DRrtanJVq2fCfZW72Y6KuVGq4vU9OLFtnalX558wo6UJyFKs
         icGHPB937WGKW2MrqGwHor3R1ik4X9I0zDhxbsHfoNPmOKK4DktjsYoBuyfw6bYays4g
         fznw==
X-Forwarded-Encrypted: i=1; AL+hErGr0p9YbLQdlxH9scvbxHNE3/V8uWJ8iL/8Hpor6cwP+2r/3X3yIEH63SctEQyBlalrSuZJHYmfcf6GF4mvF3Bppw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG2TpzShZ4949FXyjODNSfkxgitkwHpkql8m7qjEG3uBYy7Dv+D
	UtiWWS9dW8wiYO9k5+RcIE9+XI4POqMQwYWhHRhubI3QLCNE90zxFmaASnfUmMeNwC+52H6UtOq
	nxH0ESpHyLVgLpjMkji35kn2FMs9FBQg=
X-Gm-Gg: AZFdTZf46KT0VeKRrXA8jYMAyGFicmzZy+2tLCLn1HiMN4nC7i+M4ToSQ9u8m7H0Ds1
	GOlZwZuT3BsFBh8ltpBGvjrnXzCp39lrZzwG7EjSRlJxkQwzTDwweH7hDonx28oeHRKfO9EdMcQ
	EdGfYeabZOSchV/vKaR4RUTLztNroLvVuoHQV9Jdk/EiV1BdPA4wgbf5y+hG9Anz1Cqy5vAKTrN
	ebtyovgERUABeFbVp0Lvq22Ij6dahAfsaUE5lc/0TrudxW23uWaRlDCmzSyrtKueiWBfcr/uCDS
	rMOI6s8xnxQ507ZCIdFUVhXz8p5PtlXa25YyQWSB1PgKLNbkNzWTztkLpXtaMB28pd8MGaMPg6Z
	OWxpzVBPh1Ippsb23ukg3A+WtM/Ik1WLGIwdtcMK98XunP0ELANWoYeH8
X-Received: by 2002:a05:6820:2916:b0:71b:b200:2697 with SMTP id
 006d021491bc7-73ac49a28ebmr1875102eaf.24.1797955787254; Tue, 22 Dec 2026
 08:09:47 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:09:45 -0800
In-Reply-To: <20261221-passionate-gifted-beluga-4eeac0@quoll>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
 <20261221-regulator-s2mpb02-v3-4-98160fd7eabf@gmail.com> <20261221-passionate-gifted-beluga-4eeac0@quoll>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Tue, 22 Dec 2026 08:09:45 -0800
X-Gm-Features: Aa3M54rD2SEO9EMWVMD5ZIw_xSOvFTMnUil5N9ojiehIIZlypP4Z_8A2ujzWdlI
Message-ID: <CANiBRxcKrZ0qFSCTeJdinhi5MvExDLMHxkrRSVuhEiZ3h60Myg@mail.gmail.com>
Subject: Re: [PATCH v3 4/4] regulator: Add support for Samsung S2MPB02
To: krzk@kernel.org
Cc: krzk+dt@kernel.org, andre.draszik@linaro.org, conor+dt@kernel.org, 
	lee@kernel.org, broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Krzysztof,

> You should explain WHY. I think none of the existing drivers did that
> way...

On S2MPB02, both bucks and BB1 (B1CTRL1, B2CTRL1 and BB1CTRL1) use a
two-bit enable field in bits [7:6]. A nonzero value can select
external control by PWREN. Disabling the regulator clears both bits,
so reading the field at the next enable would lose that selection.
The generic enable operation with both mask bits set would force the
rail on, even when PWREN is deasserted during sleep.

That's why I save the initial nonzero setting and restore it on
enable. If the field is zero at probe, there is no previous selection
to restore, so that case uses the software-on value. One known
limitation is that unbinding and re-probing after disabling a rail
loses the cached boot mode and falls back to software-on. This is
based on the register programming model; I haven't verified the sleep
transition on hardware yet.

Best regards,
Jiang Tianyou
