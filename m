Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796092242;
	b=eLg1UEZRLkwGXEB1NL1x09Py1vcBDso976WFkMVqQ3vTTlrRDcnNCttfd4kZLVHkdFva
	 uypeshNlCj8YXm1sMkDX3G0dOtMFLGud6OBH7Ke5zJKH8oZVeGkI5nPYUGU8sdgX92l/v
	 ivKWWrbQmlGs5PfnJWFiF5Oh/IuwZnXHIhA+MlbfjeESW1xdWAA1mGMR8dk+rG1k5Ks/3
	 m2kCjx8YFzPu8y/BuJDVpyEJLnZGUq3blu5GVij6I+tX2Wc/ywWBTLCDis5Rynv1Td8fd
	 j309D+ZlDs2Ii41YM5rIpD9NY1Df5RmakAmxqS35W4q2lf8r81h2gcfj46P9Caz103Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=FkAsap3ZSf8A6VaYrWEH7Jlfft1qp3L6LuatG8QF6jE=;
	b=3nRepsPfmQjKDTDm07Gmeu2uCOGmpbZO/WquXzAyxLoaZnGDmg85Hz0GHPkzIVlwUe/D
	 gzHq9jQ4aBD38H1jVbGpCEPW7t9XROzEc1r909Jt7POnPYUesOw8RZc1CGUj76cwjOh8j
	 8n9VX1VcbJ5cahEAy4I/MJuSOKivg61WaRb46oCeJgWq0B4N7mux/qlNycDRNthqdmtpf
	 yfqx+sUxSh5IlyxYgD3HT4YIXvih8wWw8T35jfR2Twe3gQtMUX1ZS/8EVoSvhF0O2Tz+e
	 1Ys9gPs5Y+6GLXnxtyxJSrYgtBzPqnv3/rLfzLoe7abfb6lwVfEXfQ5WiwKsFigyidw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vYqxS8G1;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 326FA606A320
	for <linux-samsung-soc@vger.kernel.org>; Tue,  1 Dec 2026 02:30:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 326FA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vYqxS8G1
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386cf1041cdso10758768eec.0
        for <linux-samsung-soc@vger.kernel.org>; Mon, 30 Nov 2026 18:30:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796092241; x=1796697041; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FkAsap3ZSf8A6VaYrWEH7Jlfft1qp3L6LuatG8QF6jE=;
        b=vYqxS8G1RdDJs7vuoNiak7KbJZmSpYMe+BdQO/y0ts2GcJR1EOB/LRegakYF7Gcly0
         KZGsdJThKvG7K12ilVcG5WmmAjUUqMcKeAKZr6LrbIM1qpDRDmFkwfb6NwBPom9Eb2EP
         WjR5F4KxygfIUi7K1+8rtgeJDIVDO2VaW0NM9wDilmmizHJtxAQR1if3nVWH+rAS4G6V
         LBah8igBf8RopbEg0pm16UjOWmIDQmQ32XJSPCeYJrgA6NeF1bSN/3i+H7l5W2keiNCe
         ugoP5VE3Wlij3Y5nPk7dHey7BIX34MHf65r6kR6BuhOeI812xjpyp2GPFZUjYMTu+VHS
         NdnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092241; x=1796697041;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FkAsap3ZSf8A6VaYrWEH7Jlfft1qp3L6LuatG8QF6jE=;
        b=UPGiPGQRl94kbC//VBTTw5TrfZxS7lf0Vfmbi/9PR+6HfiD0ql7D2Of+JeMGM9A24m
         vOhCPva9654P8hlSLluhrJk6AhKZsrN9UfMoSjJJCWbOAShO+XKfQLmlmtIf/UXx/b1h
         yF6y5gFUe5B6y0g6nnYuv6AMD2NxH0e87EwIQ5p74b7g8rXdhZONkCj/S2rMp839t0F7
         mjctRyYpQ7CosdmU/JaKd8OUH9XiH7remqaoMHHArCdk4xVRv/b8+PzeVu/7MvX6uXk8
         41LqBI5tnyFB8GpmTXrcGTGdZYfom/Zdi90EDYIKnKSUxIFbzAfxrdYUumF4Xt5OmipU
         wqog==
X-Forwarded-Encrypted: i=1; AL+hErHjfnCcP9gYisOQb4znfl9NFobP++pQwBVe9B+9fzYcHBtcJkpwMlDvrj4MP7PLkBvgiFN2OUaeFk5CsY1aqBh7/Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z8buL3nuvIKkXDBM6KrCHa/9azhRY8wW4ltEAS1lLoJFUlUHqyI
	GKKOYBvcapvbTaUpGIw+plHjF+DstyyX4WOqZg+ojMUPDt8ZGTIRXQLs
X-Gm-Gg: AZFdTZcEmyATcQITRnme7ZjcHL5L3Yc8OphTklsgzx9PhEpcl7W6sjty7eokX890afL
	+BlrjmYQckWoryPkrcSK3VqokxVzTVqIjXxrZZr6IxjCS9NUkkIjLD8mdpUDQL1JISHgsmfkAQL
	4xmuhbNmzvOxH8UdSs8CnAsNRVIJvYr4WRZrcU2aT2e4Hy2K82unRnUax+UquEPtkPzk/RPZERV
	mY43DhlUD9MkPcWj9FfIh3sCwcCH0XisXo+6IBJWJSa39oj6i4VOc0nPxVSmAQTmE+vfAjm50IT
	j549C9MMFYs5OSBlHUwVAVMR0r0T64JGblCsZibqrLDZJRDKYEpESBQYKP/CQQ1Gs7udb9k/Rag
	4XfwC6xrNY12Lh884BWoNSos8WoSz0cHrnKqcZH4qDvxZ1+9h6iodkjA2R3TWVFlF6Hc2etZFlH
	O7m784/wjLHb3x72xn0xRaqUGc/SFuy78nOMpHkwGiOAlD81O1WJ5fNetVgJ53/n/MnaEYK3/MP
	2TttSlAtZO0pEMhAI0rPQCPw5PJ5NMsd3HLC5EdzVLk4l3dDFdaNKQgUL7WjQePhmG2ERiPkcHd
	mpfPMXBSCECL6IGUOKMSSvhw/NnLqHA5AV4ZhtM8xdSlSz+3Y2eIibt3Vn74TNDrNamK
X-Received: by 2002:a05:7300:8807:b0:369:5583:bf4c with SMTP id 5a478bee46e88-3856ff5bb62mr35992877eec.28.1796092241004;
        Mon, 30 Nov 2026 18:30:41 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9f42:1ffe:38c8:d6a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e96bdsm96714881eec.7.2026.11.30.18.30.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:30:40 -0800 (PST)
Date: Mon, 30 Nov 2026 18:30:39 -0800
Message-ID: <325f9e8691d99808ca84e9b1d30a6718@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>
Cc: Russell King <linux@armlinux.org.uk>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Mark Brown <broonie@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	patches@opensource.cirrus.com,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/4] ARM: s3c: crag6410-module: software node conversion and cleanups
In-Reply-To: <20261027-crag6410-module-swnode-v1-0-2f885799b6ad@gmail.com>
References: <20261027-crag6410-module-swnode-v1-0-2f885799b6ad@gmail.com>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi,

On Tue, Oct 27, 2026 at 02:29:54PM -0700, Dmitry Torokhov wrote:
> Convert extension module definitions for the Samsung S3C6410 Cragganmore
> board to use software nodes and property entries instead of GPIO lookup
> tables. This also fixes GPIO chip label errors, corrects the WM5102 LDO
> enable GPIO lookup name, and drops the custom WM8958 device name that
> broke regulator supply matching.
>
> Additionally, remove the unused CODEC_GPIO_BASE definition and switch
> codec platform data to dynamic GPIO base allocation, drop the empty
> wm0010 platform data, and configure the S3C_EINT(4) falling edge trigger
> type for wm0010 in board setup code in preparation for dropping
> platform data in the codec driver.

Gentle ping on this series. It still applies cleanly to next-20261130
and has no dependencies on other series; please let me know if it needs
a resend or any changes.

Thanks.

-- 
Dmitry
