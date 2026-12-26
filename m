Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=149.28.215.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798300536;
	b=SP0XLdlHqazRXu4g3yLm0zcjHKsAsaQhaoGRYOgUW9r+hcowc6NGVfvAZFbthkwsFwN6
	 08Ku1rIWLxeFL5UnqWdRHw3fUYT8TUjGKtztVj902Wu5lYq/SgQ5YAiHblOlSbcaAs+bt
	 MgUJdk1ukwCoDfbA9bwgbdj9j/hOrMaD4iez6lJX0LmtjfSMuIYDB2uts3zVUQW/V7NqB
	 UI8OfPPQV65gDRh9bG+/9si/nYS6KtgB/0N0aLH1ZpN6JJEPn5CB8Wzbfgony1LjQqruN
	 /6n6Mu8ujxc0um4X3svtDdOjMZ+nQSviR3DWbfZuvHJgh3T3OAOYK223HnII6qJMX3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798300536;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=u1lfcfkUdevVRNFuwkgV9yTXhzi/kB3oh1bgSiyGVig=;
	b=Ypi1vGkLs9m6lkcWbAsvnS3YV3tLzZugUQ2f9FFFE4G/Eta3tTiWfP/dAw/FbpCj8ohq
	 RjygnOv9wM+mWZq3fp4GSm57dgmkIPU9kuDcbjVmXOBkXywCJz287yyzlIb4s6kWDWazT
	 sw0bPOFER1xpu9UyhMKQe8g+AU8mfry+9PItUKGjAemA3ohJ6f9AREL83kL5crVisY4Qs
	 iLuMIHr+8G2kzcQwPlBp3TxZDh2Z68/PUU5fmwBST1QHLHsfq6a3Ch6CKpwvh502HSg8X
	 MFomm4/9Qje/CrYZikXW2TnQ2wW+2qRJ/u/Q7yQlh39FNDahQN5UUe07N6G0fZ5nydg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lineageos.org;
	spf=pass smtp.mailfrom=fe-bounces.lineageos.org;
	dkim=pass header.d=lineageos.org header.i=@lineageos.org header.a=rsa-sha256 header.s=fe-2eefaa527c header.b=jYiX19GB;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=Cxz369h0;
	arc=none smtp.remote-ip=149.28.215.223
Received: from smtp.forwardemail.net (smtp.forwardemail.net [149.28.215.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B643606A320
	for <linux-samsung-soc@vger.kernel.org>; Sat, 26 Dec 2026 15:55:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B643606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lineageos.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.lineageos.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lineageos.org header.i=@lineageos.org header.a=rsa-sha256 header.s=fe-2eefaa527c header.b=jYiX19GB;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=Cxz369h0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lineageos.org;
 h=Cc: To: Content-Transfer-Encoding: Content-Type: MIME-Version:
 Message-Id: Date: Subject: From: CFBL-Address: CFBL-Feedback-ID;
 q=dns/txt; s=fe-2eefaa527c; t=1798300528;
 bh=u1lfcfkUdevVRNFuwkgV9yTXhzi/kB3oh1bgSiyGVig=;
 b=jYiX19GBKFoidPeq+/pcZejecP3Q+felDE/WtrLhq4mFhmvYTAJvjifXhEv9crxiNE8Ztt4pz
 7uoCmIywERfCtxXeOPQ9AlLx1P3Ub49U66NOivzactwOqDuzX/LlmetHlqruDwY5dTIzYab9BUf
 pqPBm4auxmkHieBeE+o37Ko=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Cc: To: Content-Transfer-Encoding: Content-Type: MIME-Version:
 Message-Id: Date: Subject: From: CFBL-Address: CFBL-Feedback-ID;
 q=dns/txt; s=default; t=1798300528;
 bh=u1lfcfkUdevVRNFuwkgV9yTXhzi/kB3oh1bgSiyGVig=;
 b=Cxz369h06j0b8tENopzGJeaYGsikHgjVdNACAJpQ1vXkOgZTiZrWJ2DTZ82ei5d4i6l7V8yd7
 bb5CAgk0f00vjoeup3SJDCCXhOviUItGzPtC7/9VLZWBne2WYj+Ik7CF8p4WalscInQP/iiApD1
 tclCADkjw1Zm8ZHQjiAKdQA=
CFBL-Feedback-ID: 6b2fe36e65b735d5819236b6:2e4e5e714b6ca9e5bac77a91f27f73f6
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b2fe36e65b735d5819236b6
X-Forward-Email-Sender: rfc822; niclimcy@lineageos.org,
 smtp.forwardemail.net, 149.28.215.223
X-Forward-Email-Version: 2.19.56
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Nicholas Lim <niclimcy@lineageos.org>
Subject: [PATCH 0/3] ARM: EXYNOS: Fix Exynos4210 suspend and turn off more
 supplies
Date: Sat, 26 Dec 2026 23:55:09 +0800
Message-Id: <20261226-i9100-suspend-v1-0-47d9e9d9a361@lineageos.org>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KsMf21gMqWW5CqlCzGjziaVDJVC8
 O6C7wCvw7WZOjJ1ND3M7VuRKQ6EeZvqqsEKMkFYxigyBkuROfjPd60l6GPR18wlPYUxEPami/3
 v7/05zwv41e8VXwAAAA==
X-Change-ID: 20261226-i9100-suspend-e3fe7c0d9520
To: Russell King <linux@armlinux.org.uk>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 Nicholas Lim <niclimcy@lineageos.org>
X-Mailer: b4 0.14.3

Hi everyone,

LineageOS 17.0 on the Galaxy S II (GT-I9100) uses Samsung's 3.0 kernel,
which turns off VDD_ARM and VDD_INT in sleep. When I did the same on 6.18,
the device never woke up. Leaving them on works, but it didn't make sense to
me that the old kernel could do this and the new one can't.

The reason I found is that the L2 cache is not invalidated on resume.
The 3.0 kernel does that. Mainline did too, but it got lost in 2012.
Patch 1 adds it back.

Patch 2 is a separate bug in the same file. After one suspend,
CPU1 resumes from coupled AFTR into a corrupt context.

Patch 3 turns off VDD_ARM, VDD_INT and the GPU supply in sleep on the
Galaxy S II. It needs patch 1, or the device won't wake up.

I tested all three on my device, with a kernel based on the Android Common
Kernel (android17-6.18, 6.18.70). On mainline they are only build-tested.
I have not tested Exynos4412, so it would help if someone can.

I used an AI assistant (Claude Code) to help debug the hang,
to write the patches, and to script some of the tests.

Signed-off-by: Nicholas Lim <niclimcy@lineageos.org>
---
Nicholas Lim (3):
      ARM: EXYNOS: Invalidate the L2 cache when resuming from sleep
      ARM: EXYNOS: Restore S5P_CENTRAL_SEQ_OPTION after suspend
      ARM: dts: samsung: exynos4210-i9100: Turn off VARM, VINT and G3D in sleep

 arch/arm/boot/dts/samsung/exynos4210-i9100.dts | 12 ++++++++++++
 arch/arm/mach-exynos/common.h                  |  1 +
 arch/arm/mach-exynos/sleep.S                   |  7 +++++++
 arch/arm/mach-exynos/suspend.c                 | 12 ++++++++++--
 4 files changed, 30 insertions(+), 2 deletions(-)
---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261226-i9100-suspend-e3fe7c0d9520

Best regards,
-- 
Nicholas Lim <niclimcy@lineageos.org>

