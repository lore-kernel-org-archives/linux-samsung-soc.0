Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.109
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730886;
	b=xTbfRcda3j/S0uaFUR49pf+EOChaHVIQ72tGICx1uoVl8mWWWAZrMxDYaM0bS7rDRmgM
	 K1DX+n4Gld2fN/FLEJCDVh8mx0n0Cl5CzRtLIEbpSOOGAS8cwpdpS3+fdBuToF8GCsj3j
	 tca+AYKkGCCcyNwxGlohjrrhDNN19HfemF5aMjyNYxIUG5vuFGPk8e2pCF62nvPFhcaT8
	 jhSJktI2fG++2pv07hzJcFvp4fqRjla8aiAsU+LVWluMq2cr2DQvKxdqwmxGmEGCvRPFT
	 +tKr9DSV/cXmTQFKZ45IdB132TSjEnfbTjiM+uW5FVCr5dxatMuFddnIbemIV5lV/PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730886;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=yc785YSko/fKyJRCnk+gjYtemZoCwG44J3xXRggqgpQ=;
	b=JT9YxVKbaR6bJl757+gg3edDbIvvldFknJoR1OZwkz7iH6idIRxRfBWdwQAKwQl/k5Za
	 3Mj7ySorDrA1VEoAeFTu2BSqx4cNmMiTCRd35mi/jS+Mg/pdE1REOPSGZLkn4bngiXf8w
	 cKcjnNbYO2ua74LyDLO4MX/r7KDaq+cbu1UixQkTDrC26sFy+Gh+gYE4/DcO/+AXE/NiH
	 M1vzbgGzQcb3PzGdN7c92HDYrGDjYMJx0CHvQzVlMTDacSpjXhfQu6x953OCzHo7ApWpm
	 oEveT1TZpbP7FROy4oubT5pmKIJo4bbe+8teSj1WkkG3idz8B+LunQd4BvsZPje7mfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=soheyb.dev;
	spf=pass smtp.mailfrom=cf-bounce.soheyb.dev;
	dkim=pass header.d=soheyb.dev header.i=@soheyb.dev header.a=rsa-sha256 header.s=cf-bounce header.b=hpGHwKMe;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=NM5Jgh6P;
	arc=none smtp.remote-ip=104.30.16.109
Received: from bg-baj.cloudflare-smtp.net (bg-baj.cloudflare-smtp.net [104.30.16.109])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B6CF606A31F
	for <linux-samsung-soc@vger.kernel.org>; Thu, 31 Dec 2026 15:28:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B6CF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=soheyb.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.soheyb.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=soheyb.dev header.i=@soheyb.dev header.a=rsa-sha256 header.s=cf-bounce header.b=hpGHwKMe;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=NM5Jgh6P
DKIM2-Signature: i=1; m=1; t=1798730885; d=soheyb.dev; mf=PGIxYXVrc28zcmlx
	bGh4N3pjamJ0M3dsb2V5eGhkdGM0NjRsa25qM2l2aWtlM2VhNXlzMnFAY2YtYm91bmNlLnNv
	aGV5Yi5kZXY+; rt=PGxpbnV4LXNhbXN1bmctc29jQHZnZXIua2VybmVsLm9yZz4=; s=
	cf-bounce:rsa-sha256:FntngvSTZi11tD9c3B+upgnUjv22bf/j8YLmS2fOPQIVhp4lu6Kn
	6ZgVp4+WX58oI59P7TfBeYmZeBoVsPjCFl3OkU98PZjfeuQklDMV2yxoMgmjaWfBAR0dzOXb
	MtmmvLykNFiQc7e/o8Sv+K6G+HMyDlBQc1aDClJhWOuyk2p9M9ThA2dYfg6jvWgP2ZRcsi0r
	B5KhFaCX0nU2AiqVOZKqzxfXZc38TA1hIk9T+XIPb491fw8SCPkXVSO3PdFmX9vc/5rC8luZ
	uuv2PWb1tY1M3mTxdSk9LfxRqGSPY9EK+rRr5UDhAGRpnER/DT5r7D1vwUgt85+vbM+tLg7k
	LA==;
Message-Instance: m=1; h=sha256:krMjlAii4UARQ0gcC5MIUiOVZRIVm7YDlJN6fLpp
	8Wo=:72eQ+jj7KQIwWKsWtuO6BqxJ7zyuK/vlyvWufI5qzY4=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=soheyb.dev; c=relaxed/relaxed;
	h=Cc:To:Subject:Date:From:Feedback-ID:from:reply-to:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798730885; x=1799335685; bh=
	yc785YSko/fKyJRCnk+gjYtemZoCwG44J3xXRggqgpQ=; b=hpGHwKMeStj9V1Bz60/9NmDlX5H
	xeGvTXLO10ga0h4BuKb+zoiU0NryJg4XBBLtxGgL0PSK5Wmkgb3xPTMk3HNZJC6W2CG3tFNMubs
	0An39sRyWunihJwkziPWBlDXd32xtjciJZXrStmR/5WAJqafH9Em6T/O4Ziu7WSmiShnmRol2Vb
	LzkA73hf+VY40eR25zfa1JFPplij1uN7CYW0voCzKHIjk6dAYsuVmldNWdqpYIo9mPxY9U25+EY
	c5GdOQHJyWAMROCWcT2TnSUrKyTYyBTkAFUiQpHUxOT0FVp1M39vcBwiKD61LXmDLFnXdpTrpIw
	L8msreVSULgg3vw==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=Cc:To:Subject:Date:From:Feedback-ID:from:reply-to:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798730885; x=1799335685; bh=
	yc785YSko/fKyJRCnk+gjYtemZoCwG44J3xXRggqgpQ=; b=NM5Jgh6Pl+lOJRhZeE/KugjpkEO
	oV+Boftq8d5xmdt1U6ff61+Lbh7v/hw/VVFsxhjZBZ+rNdpJRCdr++uTOIn8kIt3FzrkvmjpnHK
	4lmIJNks8r0RTj7yyTi44JbfF6Y7EbxZKx5zULDfFqQrH8QQxrQJ67NFb399RPiJu0Akp9Dgdxw
	rYSfM3aTlsQtAB5y28VHtTVIB2/A1FAH5yx8WM6o7OpHDg0KyD0VWD19Ldml0MpZKuNcwC0kFMe
	zhZGvOFAVvPbaqozNG9oZJgcfnfOEHyDDh0Rd0Oze93jElyw4doILKueYeRgqWkCPI0cu9VF/n9
	2e7IBpxdxdg8y7g==;
Feedback-ID: soheyb.dev:5:5:Cloudflare
From: "Soheyb Boulaa" <commits@soheyb.dev>
Message-ID: <K5Xo6UcgBuaY973YHN8ECChW7fZ0NRLLcols@soheyb.dev>
Date: Thu, 31 Dec 2026 15:27:55 +0000
Subject: Pixel 9 (tokay, gs401) port on 7.3.3, for testing
To: trijalsaha2012@gmail.com, luka.gejak@linux.dev
Cc: linux-samsung-soc@vger.kernel.org
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit

I saw your Pixel 9 series. I have a port for the Pixel 9 (tokay) and
have made it public, so others can test it and take what is useful:

https://gitlab.com/life_after_code/linux
  gs401-7.3.y          the port
  gs401-7.3.y-testing  the same, plus newer work

Both build with tokay_defconfig and clang.

Beyond what you posted, it has the GPU on panthor with its clocks, power
domains and operating points (Mesa 26.2.4 refuses the GPU, 26.3.0-rc1
works), CPU idle states and cluster power-down, system sleep, PCIe and
USB3. Display, audio, modem and charging are adapted from Google's and
Samsung's GPL drivers: useful for testing, not ready to merge. The
testing branch adds the TPU, the DSP and a power-off fix.

Known problems:
- the ACPM firmware sometimes stops answering and the phone resets;
  deep sleep with the charger plugged in has triggered it once
- power-off restarts the phone on gs401-7.3.y; fixed in testing
- the camera does not produce a picture yet
- the power meter readings are not reliable
- it has a device tree for tokay only, and uses the zumapro names

I boot it through my own U-Boot build, which is not in the repository;
neither is any firmware.

The GPU support is in both branches. I would like to post it to the
lists next, written against mainline with the gs401 names. Is anyone
already working on it? Test reports from a Pixel 9 are welcome, as my
phone runs another system now.

On the CPU map: MPIDR_EL1 affinity 2 is 0 for all eight CPUs, so I
describe them as one cluster. I have not verified it beyond that.

I wrote the port with the help of an AI coding assistant. It ran on my
phone until last week.

-- 
Soheyb Boulaa
https://soheyb.dev
