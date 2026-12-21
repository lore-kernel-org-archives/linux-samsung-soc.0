Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797855069;
	b=ZuU6d0/fSyUTpQBU2hs+nf9xF++pWLNMeZRZmLx1ttoE71MnYaI55urbhCI+63mDmnLB
	 v75shGE89sqdQkHU7K5Ug4n9ISbEpWrLcszT1XG9n5q7yJqmLa9SmkMx54PYI+0cGf1NZ
	 YGxGSq07fFn20gqxkxhCJPiFYJ2nbCI09LqO7iDAdr5iZnHITRDswj9w3C6QtGVnKMoOQ
	 rIaKhKPlaMI++BbVhOWixnXG2cr0J4RrdpfumNedfn/YXg6uzxIKLoSUuDdr3KaYnoHfL
	 oDbWrcfp4LcV8Vup/26T2Yz35N0ewUsWbTEKntrsGbdVo+3D7gozfXYP01PqWGTPlZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=K/Rb7zMrQih+DrrmntL2aIMGzFeq69yrVS15/W+HO3w=;
	b=1y7SWaRYhHaj70XEct5ErCRB9X0aeQd9dLfH7PbrQ4pNMN4anMcxJtmwcBYn+nOOfN/h
	 YJoYtBUTCG8wnrMHuv7g3JXDGsqfscoFT3GTrEEL20RHPWSPxXHjzJ9k0QaX+6kVbJ7wZ
	 YfNNVkGiyfXNdRaWTXCFpGEsAf6M+n+oe82UzK457Zm5/D2GMiBnDR3A5E691a9msFzzU
	 LWjS2DPmxqiNwlh/itDxO96cYxbQPXy9Ekmic+I/Rycelmk7uNYnKG0EYLxH1Jj6kKa8K
	 fzU5aLzvbsvfjbEIZHWkKkCNshJ3MNlQgpsXhd1ZDneMhkq91yCe9CgslDv68ANwH8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o3EpXaiJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D74606A333
	for <linux-samsung-soc@vger.kernel.org>; Mon, 21 Dec 2026 12:11:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62D74606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o3EpXaiJ
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c598e3634b5so381518066b.1
        for <linux-samsung-soc@vger.kernel.org>; Mon, 21 Dec 2026 04:11:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797855068; cv=none;
        d=google.com; s=arc-20260327;
        b=Y5WUxbyDlZY+mTNqmStYQJN6ESPFHHxrHZlWd79h5jD2q3n6sx1PDOW79pufWNXSoT
         k0GVGrRBaFcA9hhM2wyfNsP5PqAFd+HWRldLug3hlRN1b3YRo7bA4igpgFQd11Oied1T
         bvgdxV3srRbNi0Kq0bk8Wy1r/sq5dNSLtmkKRLHGanGhhavB4uWNAz66bpkycsNlVik8
         /zF/FrdAMf5SXNsOYL3KofFl/n4H0NtS8tz1CCUKsSu8o9Oeiqmp3EVGdOWS6rgLnxA0
         OxZjOjUbPxmqfNlu7Blo9syc+01K93BFrIyJ06RqQqza6OAPOYhScEsIdE42AFjXkAFB
         oK5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=K/Rb7zMrQih+DrrmntL2aIMGzFeq69yrVS15/W+HO3w=;
        fh=zUQJUNtpbG/SZc+rNxOzLKftSh/GIrNiijMh8nBamZw=;
        b=WO8MSf/7RUVgj1OMeDWta2LOly1VhFmGeGE34DtkH8zI0Zq3aU1dw4U2cF13ioNs+J
         ZpV3q8bd9gwelbUvg1CJt9mQuDFYQUZleZ8pz9D+wAG2JVo9Ys01YRMIZbkiGKomnqav
         plJnpwQzaSkoYsVijq39pmASLYz9aML8eDfXriVJ1RjF1xjXAvW5/sUg5Xbl9y8mlG1T
         nTiMU9y1YhTPRItId2vTZuil1JDIFpGA4l7ZNNljwzPDMqLKDO6lJnxGU43YSp5u04Vf
         gIuHOWHuBwKpIO99hW7+69YiVpVguuRc6yqxLsk2V7PPvn21gc9X7y71zj+IizLbb9Rm
         nMfA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797855068; x=1798459868; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K/Rb7zMrQih+DrrmntL2aIMGzFeq69yrVS15/W+HO3w=;
        b=o3EpXaiJshqNMtMIAnxBPZUKnB6IVI+lrXJGw/C+IFiAXCFBdkQOY3+F4W1MV0tum2
         mqYzbfYOO9IgqqsGdq4wqxa6DRy488qgtyPQ82+KkeG1N+csH8X7nCC1lyg31+v3jCvP
         vdye+2rNbSHlYP5YLdEicVHfxviljpEqBuVD3nrcUdPgwNCLZLbbBXFpJanqWmxLLqPG
         Ff+Wrvp2OPaJKdQ3j1y2Fj2gynJ3oXzeTrBV+bOeCSbAjixwml8hLE73ymyIIPlazUVv
         dhR61WSdoErjJcOX75cEtKGsX2VMOv9fMFIbnmFiXzLSaYl93SMbTkfWBsL2oH1OiBli
         XJdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797855068; x=1798459868;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=K/Rb7zMrQih+DrrmntL2aIMGzFeq69yrVS15/W+HO3w=;
        b=WXl6cJbjfUpzYZQ5fO0Et1Jxihs0Boi6IXPQOWhZL3XA2QTV1U6YA43Jda6782+B71
         1XCw6mOgxXwUhydT1xzXJW6ENfs1yiJIMRSCP1k8pZGKQpu/HhdxnVXiFinbbpPb0/9X
         J9zhQEInA7CVy335r8JKQi8q8GVYeQ5zNb28jXvMSXoeZ8ICHlXKIYB7vwVUkixwFElo
         wnWasnn0+Z3UMxQfBCBwtIap4JIfYWBVqck8MWgjASyBe7yeiRghPS+a44tIfNE6EEO/
         DAz1rUqzAMdOscgHrPkP0liFX4kGIKlzmSNVd4FlDIOJqRSbwTOO1UarcnUOCHgHf0qs
         Aq2Q==
X-Forwarded-Encrypted: i=1; AL+hErEFX6hgW/99fumQRNLMtrvjJU3bbfC8uGJR+wK0A9x6Kw4o10d+3woVRzssBa4iV6TuBHLo7ttP8TWiD+TnSwMA7g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGnol5628bmQvpNYae6MP2iYqf26WPFt3v3mUZwMfse52bmSa0w
	4rewTwOJL75gyOqQ/Fb5moZ0dlFl9z5qDpcBqAFzcRi/m7DzvybMX38HwIDvw3JLj5H0SwhwWtt
	uxFIeBxgePcTBRbfqoebKbRSDh7QZZ4E=
X-Gm-Gg: AZFdTZdwT+Fp38b+OvWSCXlZWLTsk8SOhABxMPgjvDAU61HJoWz98dO01onjnwgRkuW
	fLQpLhqTgqSmQEr3grQKK31Vf4WEwlnJiLVkHUcwsIyiUkxKV5FkJXQ7DqHWE061B2bdibY91Vp
	WP3ivpd2p9Fy7uS9ZksnLwQ7QGUQZ4PqAugcEzlNEO7budeJDK03OTFPGj85Uec4gKeAZ+ghMM2
	91DlXXCPhFTHOnXakL70pQGpdKSYT7flZpltA9J30B//VJPC9pBPwc900wxHVI5wJHl/1MNA3Pm
	VXtvZjCmZl+kD4Fx3vkktzYG1r9C7Z+Nfj9I6+eRCD48rTQ0tF2aDqJcf8uF04S6R10kprillNN
	QIkKExZKpVYXVpdmGeEaPbuPb8LP6KyY0ekIdqN9IDb3NTLQ+DyCgG/tAHQ==
X-Received: by 2002:a17:906:100b:10b0:c56:4f24:7459 with SMTP id
 a640c23a62f3a-c599c69a6b2mr258007066b.25.1797855067445; Mon, 21 Dec 2026
 04:11:07 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220221714.982616-1-matjss3346@gmail.com> <ayjZcIqAa4DD2QzZ@monoceros>
In-Reply-To: <ayjZcIqAa4DD2QzZ@monoceros>
From: Mateusz <matjss3346@gmail.com>
Date: Mon, 21 Dec 2026 13:10:54 +0100
X-Gm-Features: Aa3M54qgEa6nGo6SOSucmDVRXUY7pwWZ8Y5leP6doZJ9pOzyHmaQhiQUblR1R7o
Message-ID: <CAHuHQG1Z5Xf8d_zAsPMd5K0Mk1R=vqBFmLi_9ziEyO0yjLzbsw@mail.gmail.com>
Subject: Re: [PATCH] pwm: samsung: keep the output running after a polarity change
To: =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <ukleinek@kernel.org>
Cc: krzk@kernel.org, alim.akhtar@samsung.com, peter.griffin@linaro.org, 
	linux-pwm@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello Uwe,

> > $An AI assistant (Claude) helped to find the bug, write the patch and
> > test it.
>
> Did it help hitting the bug, or only fixing it?

Only fixing it. Rani Hod hit the bug with an oscilloscope while testing
the PWM support for the SF21 in OpenWrt. The assistant found the cause in
the code, wrote the patch and tested it on the board. So my sentence was
misleading (and the "$" in it is a mistake of my script). If you want to
change it when you apply the patch:

Reported-by: Rani Hod <rani.hod@gmail.com>
Closes: https://github.com/openwrt/openwrt/pull/27465#issuecomment-7895131898

An AI assistant (Claude) found the cause, wrote the patch and tested it.

I can also send a v2 with that. The next merge window is fine for me.

Best regards
Mateusz
