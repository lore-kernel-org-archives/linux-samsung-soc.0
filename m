Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798395871;
	b=VRkEcE+vZttQHuXkOFBsDFFlyW5FGlk0drAIpRPvs/ACn5atZ3oPNnMx7S0E080rU0ps
	 5LK82XKIRxeRUIk9eC0OeG4nAuhIQb/1SAwJJhi9f1QtmLirIrQSqAxgBoGdRhZWKtJ9N
	 QIRaze0Frxb+hwM4f8Ksp3dxEsjBjMNe6XaIYYLZHHNwMcqmGrD7Q6Xf7ey28oARC5sBT
	 dR1dPZVpOCZ0ScPoPCzktq4/Fv9vCGHyNsMTyagz7G0LGqowVnpWJfnKzR7vGMXJXFefh
	 v9lhJXWvLkGF+KJz45oMSEKh7U9W4XNRWc8nXmlXyM0cXGa9GwCak6RlzI/yy/GHk+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798395871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=hN8ErHFAXSa7f28mrS1xmngrY1gNdA7LhWDPPbnL16k=;
	b=NQh3WsXRIG2cMIBXMyuTL/F6iv9iobvns450IavKoSSDury6j0iWXr53J7f304u68dOG
	 XiX9wf9e8keaW9r0chZb/iZsqfOEFNCJUZD1UzD1l0Xp/VZNBmm93dqS96tRUCQxNGTXy
	 oTEFZv7kiMvkef3lCvWRaG2zlpktpt1OYofAQr/J26VSvEso74cHIzEpZQyA+REBlqcRI
	 GZmBkjthBZSUFomROF+HTVOoNvysSSNpnJz5G6zSZsYCYr8oOMoEt2dyrIFePz6/MxD/I
	 2MmBbIPrYjcmGIOX2NRittK2EoxA2RZ+z8GWciFsyhDEu+SEJkw55KrTO2YQzoBxAYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=psQSHbse;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF0B606A31A
	for <linux-samsung-soc@vger.kernel.org>; Sun, 27 Dec 2026 18:24:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DF0B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=psQSHbse
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-56081eabcefso37929121cf.0
        for <linux-samsung-soc@vger.kernel.org>; Sun, 27 Dec 2026 10:24:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798395870; cv=none;
        d=google.com; s=arc-20260327;
        b=mJIpeDaKizw4Sr0i6sLHVtm6poyy/QARVnj89DcGWVTFWDKZlgfmwZJTOBb5qTVtNs
         ofYGbV95D+VdAHl2/BZaITZAczpwWb0CjOcBMVeb19lK2qKshOyIhphhdyxuCe4z+96u
         bYpK19z3/uksnCOPyqJajGr5fm9UQEIkVFkIdPSxvW7HwD7uduCgob05TZRoaN216Kk+
         lBJfhjUFPLtE7oxlCwcXbdRKDhwzm6Z9CF9G7GPaqY0Qxs6AMl/Suj1hysIpT69oFIo+
         wyun2ioOk1QaPLBzCjus4DcsWk1ZuRUeEysIj5agduWLLIbNnj1o0xTsAsoTfpq1X37y
         uf8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=hN8ErHFAXSa7f28mrS1xmngrY1gNdA7LhWDPPbnL16k=;
        fh=RjKf1KNOXx2W2s7q77a2eRVB1Os0Bl8RToCJIgIQZ1s=;
        b=ozm4JWX9bYIfCL2HuObVns0UOYV4e9hVvJRCfc6BnF45g7LkOrzqFj8DPI2EVhAooZ
         cK1cBLfr/bZKfTsBlA/LyzgkZM7Y4SF0DRxQ8nhsb17GKiPgV6xLxvoDivj2uek+Y+ZD
         r2M76kUNYVHBcYbWymdDaA/4VE5G/yvRYkxj2/rHC+Ks6O6+Yg3273NrnoFJZX33wFED
         7R5CrNYnfTrz4NF4ybKQiXcnQWX26wVZpzayt7vUR5gdjoJ537oZF0z5gitZTWzvYLzz
         Huw7ksbyZz8JJ9Z9NjGq/pWcBkvViTHbPHs/BwN17Yt5fxhI/R00CS9u4cAf1Rbyu5Vb
         m3ug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798395870; x=1799000670; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hN8ErHFAXSa7f28mrS1xmngrY1gNdA7LhWDPPbnL16k=;
        b=psQSHbse3cmIy/pNCwcU292Vr0ZlveBAdbvdt9SG6qJWXHjlDBQC/SJEy9OYfoAm6n
         0WMwBsxK0t0NWnT8CCG9OG3Dg6mIit+updm5SwZVOztJGKUbikFOkEzh1k2zOoVtnPG3
         TRIDGBnsGh2XCTO/3M8rnSfXDfOwU0SE+g2fEKu7mwfY2rHa9EwXLudx/iccckDD4kLs
         idupK4KANG3hLMPclIFa3dynSbmlnbgm3PEFqYzv9CCkE9Fm4X95CmNtIXuxzij2U2O4
         DBmp17WHRX0X4emb4NSiYk+WC/4PcU9E7F24F/v03yD/h+Oi4hzMR06Dj4GzgTM1wb8N
         PHIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798395870; x=1799000670;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hN8ErHFAXSa7f28mrS1xmngrY1gNdA7LhWDPPbnL16k=;
        b=T6h5vdJ4HfS0tsV0mVRf8BNIdFt5tsJZjFXd7NDyyhkT1EVD5RHHMJ6fEsMTCKFR2H
         IY+c0AVW/VDVf9ghRY6hYPOcITxcBfml7qCauz48rKIKEFD852hSOdZoj7fm3Y1OZEoj
         z2AzpLqhIKO7Df8xo1qBE2Wa/UXb8X6xO4ivZO8TyncblvtnV2LraUqsUOgCira7ZdYL
         i8kaK/0HNgHBGUxEDvfnOWkSpgeo9+e+Pf3c0mnJ+UvjKGk/OA7AKcjHLXTrPcGMnu/Z
         uYBXYclFYOVwW3j8o7CDfm61A5rBtdLMf5zEAhWgbm8otjEgt1ateaXvy2GrahqRBUPp
         EVDA==
X-Forwarded-Encrypted: i=1; AL+hErG53c1faiskdJo77eQoyf4DUWkX76OPslS02mxnjuFiUUTHQtxS4j5mX9xdRVO3zVcNt/NtI4AUtnPr6Ma9iqFx3A==@vger.kernel.org
X-Gm-Message-State: AB4q+uEeFH+rUhIJ219nEj3wIl+Be7drRERD8TV2LDxNQFt6hgy54Cio
	KEYu9qM1uWl57RUgXs8iGnXj+QTsX6dFTGtM0Przbhn19LT1BEK/ejazFU78d9RQZoS4oLo4Yko
	RyqsAH9g4JbpI7AfOy0DJ3Hm2OvVSrLs=
X-Gm-Gg: AZFdTZetn1AXk/BlJhutv7jDDb4mgzGR91bKF9EoVOcB2RiYbKpFAHhXbFv/bzHU+j5
	xRkG0lq/SW5uc+Oy2/2Yradr5MKe6SN2b8UrsZB25EkUmFu0cOLu5DxbF0jcaPyYfcEjkyITC/y
	bzc3T1HWNj/srcApgN3qVfwmC84W3oyHHuVuDVxFbZ706rSm19QCacb6WR8pbYAPLUCzsLNWXo3
	7jZ8aDQviQAgi85OGrCcWb5pHY/PrgAsWefn/EXjTEW22+2YSE3RWA/RpLqnc9YwpTvPqR5Hj3g
	/tGPdFfZCursL7HHgwG5DCKV4iqMAdEGeNuZyKTyMY9OoNDa/9TxNMATfWCeIt+Z8mJsgDJx1x+
	Ea112mMgeRU+8UCAvY7pTRO7PGd6GaFBCxvV66EsPAJZ3Xnv6p637yAeNUsVc86LXP0VhVVd6HD
	2QJbPOQx0Ey7nkFB4GQuP3LUrpY+PK1ax8ibc82Niz
X-Received: by 2002:ac8:5d52:0:b0:560:3d0a:6c9d with SMTP id
 d75a77b69052e-5609bf06e4amr248199931cf.62.1798395870038; Sun, 27 Dec 2026
 10:24:30 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227123318.615-1-hacenbm144@gmail.com> <20261227171409.GA133626@l14.localdomain>
In-Reply-To: <20261227171409.GA133626@l14.localdomain>
From: hacen BM <hacenbm144@gmail.com>
Date: Sun, 27 Dec 2026 18:24:18 +0000
X-Gm-Features: Aa3M54oy0bUyg73pwTvdi9HKE6sbztDzOjl-2-KvsC41z7CeTxwJkizk5ziZA0M
Message-ID: <CACxOQYQvYMpZxsM20iLmtY-wEcgj_g5LT8TMt1=8Xc2LYsyy3w@mail.gmail.com>
Subject: Re: [PATCH] tty: serial: samsung: Allow baud rates up to 4 Mbaud
To: Henrik Grimler <henrik@grimler.se>
Cc: gregkh@linuxfoundation.org, jirislaby@kernel.org, krzk@kernel.org, 
	peter.griffin@linaro.org, alim.akhtar@samsung.com, 
	linux-serial@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Henrik,

Thanks for the review.

> Does the vendor kernel for S22 change the max baud rate in the same
> way as done in this patch?

Same place, but a higher value. The 5.10 vendor driver (exynos_tty.c)
passes MAX_BAUD to uart_get_baud_rate(), and MAX_BAUD is 4800000:

https://github.com/LineageOS/android_kernel_samsung_s5e9925/blob/lineage-24.0/drivers/tty/serial/exynos_tty.c#L87

I used 4000000 because that is the rate this Bluetooth chip uses, and
the highest one I tested.

> The above paragraph belongs below the ---.

I will move it in v2.

> Please test on 7.4 as well, you might very well discover some other
> regression when doing so.

I will. My tree for this phone is on 6.17 so far, so I have to bring
what Bluetooth needs to 7.4 first. Until now I only ran the
set_termios code of 7.4 with the change on my 6.17 kernel. Bluetooth
starts with it, and it does not start with the unpatched 6.17 driver.
I will send v2 after a test on a real 7.4 kernel.

v2 will also have a new first patch. The Sashiko review found that a
clock which is too slow for the rate can give a divisor of zero in
s3c24xx_serial_getclk(). Please do not apply v1.

This reply was prepared with the help of an AI assistant (Claude).

Best regards,
Mohammed
