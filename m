Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798725899;
	b=NuXncED4URkDANdNZc7Ex713cskuZSc91KytjOzRiJ0kwQvYMhT9ZZWZ8J+GWmbJ3rOx
	 aCrFTyBB4H7ZKPKpCjpG9T/CBmNrJAFO8f5mLAucZW/i3cRSHbWUlalJ0r6BM1ZUKkycR
	 2BqN8xLATE9sdC59YtPzQIRxFmHODlPFmp2ct+/llPsXcupxhoxR+DX+ae+3Gchz0o+cQ
	 Uq9sA5Lj21dPf3aJn642uY4X72tma1k9tKaQ2MwLHsC360X5wPvuHw0iY5qnDM5FaKP37
	 XUJ+apcixOpkMZGDgb3w5RXyGdq0zzuy5WGTxelYxols81fB0sGw1zT9Mvytel8xCQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798725899;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EF0CtYw0QRLRC68w0x29MqoCdoa4Y11sc5iLR8HwiSE=;
	b=2eto5pYtUTAWTWkuryq58Dnk/Z4/krW3IHoxdiQuMfoD7+loPtn7ZHtHfygNfeyGhWJ+
	 jpbnZTF3+QB/vxQWfFINEUJ4iXGyhb7Y88OcXNP5FBKBlGrYSeCHT6g2sWUxaeK1rVYgR
	 +EwIulFJy5gRWw86q4JlaEAwY8u+Fs5nNgMR1SyhBxbn1frzZR8GY9jZmSGp+9X03lIIt
	 FtWUszVXTe2gaIPrj3yQKQo3CSnAVZwb3vQalfJn3ejluMf6StB47qi7E4cxk3M+EbfKv
	 OHuqk5fDXCCQVnKNUa6fRtSEtfZIvfGoaDlenlNYvSzC6cRN1AMcGFjNuiZ4+m0lI6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=grimler.se;
	spf=pass smtp.mailfrom=grimler.se;
	dkim=pass header.d=grimler.se header.i=@grimler.se header.a=rsa-sha256 header.s=key1 header.b=QSudNXtx;
	arc=none smtp.remote-ip=95.215.58.50
Received: from out-50.mta1.migadu.com (out-50.mta1.migadu.com [95.215.58.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25580606A31F
	for <linux-samsung-soc@vger.kernel.org>; Thu, 31 Dec 2026 14:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25580606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=grimler.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=grimler.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=grimler.se header.i=@grimler.se header.a=rsa-sha256 header.s=key1 header.b=QSudNXtx
X-Envelope-To: linux-samsung-soc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=RIt1xgdAiFA6G8TJ0TIusk+Lme5/wovN+MemE81sbTY=;
 c=simple/simple; d=grimler.se;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798725895; v=1; x=1799330695;
 b=QSudNXtxI56Q+iK+AS4a9WSQn/+vSrD+hAi/YBZLeRC9re7ui5Mc/UMRA2nJOrDUXqPLNkLd
 GFcsrpAhu96EzEg5X0GwTA+ZhO5PAfpCS1QAEg41qFrDsnRY0cCx5g+PTmaufuC3E+PgQAoud8I
 xbqfJxarwfFrcGM5CS9LF5hA=
X-Envelope-To: linux-samsung-soc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8e6361a914c18f83;
	Thu, 31 Dec 2026 14:04:55 +0000
X-Mizu-Trace-ID: 8e6361a914c18f83
X-Migadu-Flow: FLOW_OUT
Date: Thu, 31 Dec 2026 15:04:53 +0100
From: Henrik Grimler <henrik@grimler.se>
To: Nicholas Lim <niclimcy@lineageos.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>,
	Russell King <linux@armlinux.org.uk>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 0/3] ARM: EXYNOS: Fix Exynos4210 suspend and turn off
 more supplies
Message-ID: <20261231140453.GA83897@grimfrac.localdomain>
References: <20261226-i9100-suspend-v1-0-47d9e9d9a361@lineageos.org>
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
Content-Disposition: inline
In-Reply-To: <20261226-i9100-suspend-v1-0-47d9e9d9a361@lineageos.org>

+ CC: Marek Szyprowski

Hi Nicholas,

This series conflicts with the the series Marek sent some weeks ago:
https://lore.kernel.org/linux-samsung-soc/20261209115304.2507207-1-m.szyprowski@samsung.com/

Please change subjects to use `ARM: exynos:` instead of `ARM: EXYNOS:`
prefix.  See commit 45984f0c70cc ("ARM: samsung: Rename Samsung and
Exynos to lowercase") for rationale.

On Sat, Dec 26, 2026 at 11:55:09PM +0800, Nicholas Lim wrote:
> Hi everyone,
> 
> LineageOS 17.0 on the Galaxy S II (GT-I9100) uses Samsung's 3.0 kernel,
> which turns off VDD_ARM and VDD_INT in sleep. When I did the same on 6.18,
> the device never woke up. Leaving them on works, but it didn't make sense to
> me that the old kernel could do this and the new one can't.
> 
> The reason I found is that the L2 cache is not invalidated on resume.
> The 3.0 kernel does that. Mainline did too, but it got lost in 2012.
> Patch 1 adds it back.
> 
> Patch 2 is a separate bug in the same file. After one suspend,
> CPU1 resumes from coupled AFTR into a corrupt context.
> 
> Patch 3 turns off VDD_ARM, VDD_INT and the GPU supply in sleep on the
> Galaxy S II. It needs patch 1, or the device won't wake up.
> 
> I tested all three on my device, with a kernel based on the Android Common
> Kernel (android17-6.18, 6.18.70). On mainline they are only build-tested.

Please test with a kernel that is at least based on up-to-date
mainline Linux as well. How can you be sure the fix is needed in
mainline if you have only tested Google's 6.18 android kernel?
6.18(.0) was release more than a year ago.

Best regards,
Henrik Grimler

> I have not tested Exynos4412, so it would help if someone can.
> 
> I used an AI assistant (Claude Code) to help debug the hang,
> to write the patches, and to script some of the tests.
> 
> Signed-off-by: Nicholas Lim <niclimcy@lineageos.org>
> ---
> Nicholas Lim (3):
>       ARM: EXYNOS: Invalidate the L2 cache when resuming from sleep
>       ARM: EXYNOS: Restore S5P_CENTRAL_SEQ_OPTION after suspend
>       ARM: dts: samsung: exynos4210-i9100: Turn off VARM, VINT and G3D in sleep
> 
>  arch/arm/boot/dts/samsung/exynos4210-i9100.dts | 12 ++++++++++++
>  arch/arm/mach-exynos/common.h                  |  1 +
>  arch/arm/mach-exynos/sleep.S                   |  7 +++++++
>  arch/arm/mach-exynos/suspend.c                 | 12 ++++++++++--
>  4 files changed, 30 insertions(+), 2 deletions(-)
> ---
> base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
> change-id: 20261226-i9100-suspend-e3fe7c0d9520
> 
> Best regards,
> -- 
> Nicholas Lim <niclimcy@lineageos.org>
> 
> 
