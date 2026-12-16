Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386304;
	b=PH/7k60BPYj/ax7q6ixMmKq7KaJspjI3lZeM1DaTxpB51PBD5bkrOlxOeN0YG3LLwGJP
	 GZ0ZP3Ox+X0sD2jpgIj1pBcVNPHaln9gJcC2oT8wNZh8t7vKkVRprRKE3IjrhRv8rcYCi
	 PzCs2+OiDl8/O6eaNZR1p0sSO1mVZpOI3RDnrfHwI+m75/LKUMq1cmlWm8iTsMNcklh6z
	 ZlRZNyKwJdAi3HNBbXn9Gnyfnd1xMxJvnQ4ABb9pX+jzC8aAYwAOnZztx9ZD2n58L0S8o
	 i8uru7/6neoccqcqVE7g37Zzls7TASq7k5PE2+NWa8+JoZDYs/nmHP/mVkNxa2OW7Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=ttYAq9toVxsOU+cbooeQ5SQDk22s5AqdfsVVa+ioxPk=;
	b=L3TiUNRcx7zeqF+wMh/l3pcleZz8WendTmZ9epQ4eOhJfTSF8Z8eRjq5G76c0YfMIGzi
	 OBFka1suviEQAEEWIpY/woqZC4bnl+o8kHAExcjE2KHbjtF34y7SoVBeL5i5xQAZJvdk3
	 dHeB2UrnIxFimliDMFHMeT7uUQN31rU5lc8VDlpAX6DZSXzdppHG0m260DY1rZL/WsgbQ
	 A6veeLHVP4WuEDNvXjuBfkWWvUdNYrlTV/cjXX7fqgR5vVV8hJmV1ezTphj70RdqBd1Qo
	 XS7JBWhnjJR+Wg8YcFJ6QmASk1knbMHW1nsjQBKKdY4pynXuLk3dfbofcOlXBXASMZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=samsung.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RW2afSrw;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF618606A33F
	for <linux-samsung-soc@vger.kernel.org>; Wed, 16 Dec 2026 01:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF618606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RW2afSrw
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so1027831a91.1
        for <linux-samsung-soc@vger.kernel.org>; Tue, 15 Dec 2026 17:58:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797386303; x=1797991103; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ttYAq9toVxsOU+cbooeQ5SQDk22s5AqdfsVVa+ioxPk=;
        b=RW2afSrwQrZfJ3CL9HwUJXxd7+LSKS1GQP0aFwaUkgsgEiagdkyi0KTv8HPxYStRwp
         QE1+wsb0lo4ezgo2Vh6aAOGRXwFMEF742I2KUGW/+1vp+9hGKjjrPSLeZG5Jsp1OMCbI
         2TO6F30Pnia1famopDHZlr+l2JFLhRU4t97Utqzf/fr/bXFiVsQLt2aXjx4H5InThhSx
         NNtnKHPNL9wISvQfb4BPTEnUMhhY4fgE8fKuI2y19EdLoQ5WR+eQDhUs8C0M8YHR9Oee
         KeSp+d2r5vB72QbqVrdViq/ujFx36LcXUE7nVgcAf1qTV29Kt7TkS/TAA90jBzNQSahB
         9Gng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797386303; x=1797991103;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ttYAq9toVxsOU+cbooeQ5SQDk22s5AqdfsVVa+ioxPk=;
        b=l9YR1bkaSgGRDUjYq3ZBDDFaXK2bRlyiTwUTQ9K9ZDD0WiIX6LyOUVrtK2sdF/jOU5
         R/KSLMnsPCe9Zjuoknc8hInFCTjXbeWhy7FeIrQ3MXQfSo65aC94dgbl8pEhveXs5oD2
         7gxLbZQYNzzKk/d/gq4GhbwNkBJEUunvFzzJiG9mxHv3kroRUR79xAnDqcKuwTTsIM2N
         blgd0+l6g5bAm+GpHEITQ/dm3djiLE00XQjInLGGh1Mj1tSN17DQo61j//51FnTgV0vX
         g6/P+ryjSBYyw8EQfYy/BHDZ0RegWxSH8U5BRqM/LKvFzP6CPzxbM/ecFIydgeb7uGT8
         MEVg==
X-Forwarded-Encrypted: i=1; AL+hErHe4zhra2y2uKTINtXWGQPFL3urDo5d+1kx+s1rjqXq3HuW8XZrUZk9gcP/7BwPBSxvI00VwHnJT+Pee5gsaq/tNA==@vger.kernel.org
X-Gm-Message-State: AB4q+uH3gAKuTRoFbZ9gOKqKNZrb3GICIqArGebjW2+eqfiOHgue259P
	+HdFxVGCAmeuwtkunKvTFA+0XXa3tOHLjdmdhtVPWi/OOmEbLHrFQQG3
X-Gm-Gg: AZFdTZeYt9A7pXtbQFRIcZOIjEcn5CtJ64prQ+OUH4tcj4zAE17Qs+ftTfvMW6O0+0m
	qEoL75ejRcQ+lghM9go7tIcMS52NfGAnZYjBkWooAG6somizJxCk1Y2fLs8tw/1o1oh61CXWFA2
	8RaXPBQLCH2eUlzSfi7Q15Ot+DFV83NWvmHCNUaMGFvhSklJsL2hl/DBKwiIaP8uNgMTI11MIPt
	cFBOKpv5+kQuHKmY5UOlJOY5eWWiM61NH9/ClpDPgYmWqskj2U1NxdyKVZrVvDqhle0QimR3e3S
	a1JHwsXWPfD7TvKGdZiec8FWJmhwi04hRQmlH8oUOvTK4zOIpmsaj5IEb2QCN0iegXS6C0qjLGH
	yNmEdoHfbLRxTqdV5p55AtT6RssOWRw8l9Ye33qM+sKDqaPIM8txopihTlQDv0DNhLffTCIDTJ3
	HyaO0T7B7U2Bwt5eJt3ycNFxokJIAdDuO3l67zgSg+Y83nbTgpFZNZ5oHUe0F5vONdZWLJDz5tr
	r9BsVwZZ8YYfX9Gfl8rmX7cE+G+yrERrl0dIfX6Y7Vbz+ioKo9t1ybbH7UK5QTUEBSBkd17rMHR
	Q01kL2g9dh+VJ8776LodBhpI+DDgbbTcEgVhvMEZDhi2gEYnvetjiZSk26aTuuEpgBclMiIRI25
	pvlDisPj9hKoB48OQdzmaJRRZKgRLW00rbcuyZjkRzzeE/y0Yag==
X-Received: by 2002:a17:90b:4a90:b0:3b9:440a:704e with SMTP id 98e67ed59e1d1-3b94c9dac39mr412095a91.50.1797386303182;
        Tue, 15 Dec 2026 17:58:23 -0800 (PST)
Received: from daeinki-virtual-machine.localdomain ([58.124.60.88])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9352f1945sm6355364a91.14.2026.12.15.17.58.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:58:22 -0800 (PST)
Sender: Inki Dae <daeinki@gmail.com>
From: Inki Dae <inki.dae@samsung.com>
To: airlied@linux.ie,
	simona@ffwll.ch
Cc: dri-devel@lists.freedesktop.org,
	linux-samsung-soc@vger.kernel.org
Subject: [GIT PULL] exynos-drm-fixes for v7.4
Date: Wed, 16 Dec 2026 10:58:18 +0900
Message-Id: <20261216015818.29997-1-inki.dae@samsung.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Dave and Sima,

Please pull these Exynos DRM fixes for v7.4.

The main fix moves Exynos DP pipe clock control to the encoder enable and disable callbacks. Marek tested it on an Exynos5250 Snow Chromebook, and Alexandre tested it on a Nexus 10. This also clears the Exynos dependency for the follow-up Analogix DP runtime PM fixes.

The other fixes handle FIMD runtime resume failures, fix resource leaks in the HDMI, scaler, and DPI drivers, and reject zero-sized plane destinations.

If there’s still time, please include these fixes in this week’s DRM pull. Otherwise, I can resend them against drm-next for the v7.5 merge window.

Thanks,
Inki Dae

P.S. It looks like my November 9 pull request [1] wasn’t picked up. I’ve included all four fixes from that pull here.

[1] https://www.mail-archive.com/dri-devel%40lists.freedesktop.org/msg652097.html (https://www.mail-archive.com/dri-devel%40lists.freedesktop.org/msg652097.html?utm_source=chatgpt.com)

The following changes since commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

  Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/daeinki/drm-exynos tags/exynos-drm-fixes-for-v7.4

for you to fetch changes up to da9b42f6ff546bef4e49f757b3c48ecc78908baa:

  drm/exynos: dp: Enable pipe clock from encoder enable/disable callbacks (2026-12-16 10:24:48 +0900)

----------------------------------------------------------------
Exynos FIMD and DP fixes
- Preserve the FIMD DP clock state if runtime resume fails.
- Switch the FIMD-to-DP pipe clock in the encoder enable and disable callbacks to restore video after system resume.

Exynos HDMI and DPI fixes
- Free the HDMI EDID if the connector update fails.
- Release the DPI panel node reference after panel lookup and on error paths.

Exynos scaler fix
- Drop the runtime PM reference if the scaler reset fails.

Exynos plane fix
- Reject a zero destination width or height during atomic plane validation to prevent division by zero.

Exynos FIMC and GSC cleanup
- Embed each formats array in its driver context as a flexible array member annotated with __counted_by for bounds checking.

Exynos GEM fix
- Remove the duplicate 0x prefix from DMA address output.

----------------------------------------------------------------
Avi Weiss (1):
      drm/exynos: hdmi: free EDID on connector update failure

Chen-Yu Tsai (1):
      drm/exynos/gem: Drop extra "0x" prefix in front of "%pad" format

Jiale Yao (1):
      drm/exynos: fimd: handle runtime resume failure for DP clock

Marek Szyprowski (1):
      drm/exynos: dp: Enable pipe clock from encoder enable/disable callbacks

Rosen Penev (2):
      drm/exynos: fimc: allocate formats as a flexible array member
      drm/exynos: gsc: allocate formats as a flexible array member

Shirong Zhao (1):
      drm/exynos: reject zero-sized plane destination

Wentao Liang (1):
      drm/exynos: dpi: fix panel node reference leak

Xiangwu Lai (1):
      drm/exynos: scaler: Fix runtime PM reference leak in scaler_commit

 drivers/gpu/drm/exynos/exynos_dp.c         | 41 +++++++-----------------------
 drivers/gpu/drm/exynos/exynos_drm_dpi.c    |  7 ++++-
 drivers/gpu/drm/exynos/exynos_drm_fimc.c   | 16 ++++--------
 drivers/gpu/drm/exynos/exynos_drm_fimd.c   | 10 ++++++--
 drivers/gpu/drm/exynos/exynos_drm_gem.c    |  2 +-
 drivers/gpu/drm/exynos/exynos_drm_gsc.c    | 17 +++++--------
 drivers/gpu/drm/exynos/exynos_drm_plane.c  |  7 +++++
 drivers/gpu/drm/exynos/exynos_drm_scaler.c |  4 ++-
 drivers/gpu/drm/exynos/exynos_hdmi.c       |  4 ++-
 9 files changed, 48 insertions(+), 60 deletions(-)
