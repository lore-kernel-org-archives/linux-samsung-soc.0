Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374549;
	b=Ib/Yl8bRJJSprB+CWbGCn0+cP1rn1tP5LYhHK1Yi7/PZgCV9x+UNH2sD4UhrdI0RJxB+
	 7Cp9hXYya5ANwj/45ktN0iEEgDAtoKlFLsqMQ5M3DmJKBRxWhBt5Zl82MRW26t33AdyZz
	 Mxlv3rh4dKab1G4hgwOHjJ8+QOLNFnG3Y3ekjZYgf7HE+bRlHSua1x0rEByZ1MPRFgcDS
	 v600uyOemsfVrroU/nWjCGt+gymLL7wbJjJyGfbI7POkERo0/0sPtuKzKJziZs+gJb4Dp
	 K0w0r/MwvgvYsmWBn8WezeiScjrYyckmtepa4RJXvReltoUYZSbzYf7f63mquQY3+/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374549;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:DKIM-Signature;
	bh=C/3/3HhQS5mc2iUMz5NFPk06v66OERUBgmtCU2QospE=;
	b=FpU77qBWCUq2k8E/7k9GqTeTsDgjOqBaFB/6u0fVk6DwA90xTlLZRbd9fznl/9KO6ZeN
	 ly3YRkvElx0Vf4hq8TWRegBde52dLKPU5+X/nCmF2NqcujwMpW54N158kBNYYgGNAKc8k
	 YmVlT/FUY1oZoCF9LhTU6xLcixUkl+H4yL0DWbGz1zU1pMFNi67hnHZTCI7nmOYlJhx/N
	 uAeBvdMqxmUpmv5i9MLPxiCIx7slDUyeW3otHBMyN49N8xGZZd230UbSfYL6REF7V5D27
	 wfiUoF8KoMy8pf9zyhlVBWX0xlebdjVLjlghws/NMYBgmKxCXUAPkfiHKt2I+oBk4Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=kAi7MXy1;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FC23606A31F;
	Tue, 15 Dec 2026 22:42:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FC23606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=kAi7MXy1
Received: from abreu (ip-095-090-245-083.vkd79.pools.vodafone-ip.de [95.90.245.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 158F54C5E4F201;
	Tue, 15 Dec 2026 23:41:30 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Robin Murphy <robin.murphy@arm.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ajay Kumar <ajaykumar.rs1989@gmail.com>,
	iommu@lists.linux.dev,
	linux-media@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Paul Menzel <pmenzel@molgen.mpg.de>
Subject: [RFC PATCH 0/2] s5p-mfc: Firmware IOVA window with IOMMU-DMA on arm64
Date: Tue, 15 Dec 2026 23:41:18 +0100
Message-ID: <cover.1797370235.git.pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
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
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1797374491; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=C/3/3HhQS5mc2iUMz5NFPk06v66OERUBgmtCU2QospE=; 
	b=kAi7MXy1/HNYTqIXvFMoXUgyWS8Qt4bfsakRQf8te1uvFiA/0encT1q/PslUBmIOiXuzG7b+kJvY
	YZtL77cQ/bOfhLIqivW/oUBk+nlrLEy4y5Z9jw+SGz6tJfFk+PCBx88YD7lh6arkB0GSxptkyAzJed
	SFpTbGLTC3LfJXNl/UbHiKK/SS8qmjSZsN11TL+GC+0auG0SwtosDOmlHc71K9+7qEiXS6CXLVpCTo
	4Vg6zuN/2o/eWQbELtVgrEmr6+mX6CG/ToT2l1Vt6AzXMHIuX7qeg/xxQYBFB18Lwq49UMGq0ngG0n
	pwBrUJVtkcxXnWfTUsFt3LS/lZUsAdHQ==

Dear Robin, dear Marek,


In 2022 the DMA_ATTR_LOW_ADDRESS series for s5p-mfc ended with Robin’s
point that a driver with such constraints should not rely on the order
of a generic allocator, and Marek’s question whether drivers could mark
parts of their IOVA space as reserved [1]. I ran into the same
constraint while porting the MFC v11 of the Exynos7885 (Samsung Galaxy
Tab A 10.1, SM-T510) to mainline. This RFC proposes using the
iommu-addresses property of reserved-memory nodes for it, and I would
like to know whether you would accept this direction.

What I measured with the vendor firmware (MFC v11.2, 2019-02-08):

1.  The firmware rejects buffers below its base address. With IOMMU-DMA
    the firmware block, the first allocation of the device, gets the
    highest IOVA, and parsing the first header fails with error 0x37
    (the firmware image contains the string "Illegal address").

2.  Allocating the firmware block with a small coherent DMA mask puts it
    at the bottom, but the allocator continues downwards from there, so
    the next buffer lands right below it (block at 0x04000000, buffer at
    0x03e00000, error 0x37 again).

3.  The firmware also rejects buffers far above its base (block at
    0x00800000, buffer at 0xffe00000). The vendor kernel gives the MFC
    the window 0x10000000-0x7fffffff (dma-window = <0x10000000
    0x70000000>) with the firmware at its bottom.

The two patches:

-   Patch 1: s5p-mfc looks up its reserved regions with
    iommu_get_resv_regions(), takes the end of the reservation starting
    at IOVA 0, and allocates the firmware block with the coherent DMA
    mask set to base + size - 1 for that one allocation, so it can only
    land at the base. Without such a reservation nothing changes.

-   Patch 2: exynos7885.dtsi reserves the IOVAs outside the window for
    the MFC:

        mfc_iova: mfc-iova {
                iommu-addresses = <&mfc 0x0 0x10000000>,
                                  <&mfc 0x80000000 0x80000000>;
        };

With both, the firmware block is at 0x10000000, all buffers are below
0x80000000, and H.264, HEVC, VP8 and VP9 decode bit-exact with ffmpeg’s
software decoders.

So nothing depends on the allocation order any more, only on the
reservation and on the mask being honoured. Questions:

1.  Is describing the window in the device tree like this acceptable,
    or is it policy rather than hardware description? The limits come
    from the firmware, not from the bus.

2.  Is lowering the coherent DMA mask for one allocation acceptable, or
    would you prefer another way to get the firmware block to a given
    IOVA, for example an IOMMU_RESV_DIRECT region with reg and
    iommu-addresses, which costs a fixed carve-out of physical memory?

3.  Marek, the Exynos5433 (MFC v8) also runs with IOMMU-DMA on arm64.
    Does s5p-mfc work there today? If not, the same reservation in
    exynos5433.dtsi might be needed.

The patches apply on top of the Exynos7885 MFC support (clocks, power
domain, MFC v11 variant, device tree node), which I have not posted
yet; I will post everything as one series after your feedback.

Tool use: I used an LLM, Claude Code (claude-opus-5-5), in a long
interactive session asking it to port the MFC to the SM-T510. It
compared the vendor driver, wrote the code and the commit messages, ran
the test kernels on the device and analysed the logs. I reviewed the
result.

[1]: https://lore.kernel.org/all/27b927de-4523-1327-b850-aa389c8c8638@samsung.com/


Kind regards,

Paul

Paul Menzel (2):
  media: s5p-mfc: Put the firmware right above the reserved IOVAs
  arm64: dts: exynos: exynos7885: Reserve the IOVAs outside the MFC
    window

 arch/arm64/boot/dts/exynos/exynos7885.dtsi    | 17 ++++++++
 .../media/platform/samsung/s5p-mfc/s5p_mfc.c  | 39 +++++++++++++++++++
 2 files changed, 56 insertions(+)

-- 
2.56.1

