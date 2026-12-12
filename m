Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047687;
	b=YtAk8u8o1rAJyuxtWeVFJXkemmFDmceqC1C0BWUFEtebOgeZhdOjeMn8kojdgECmJxLy
	 urOIY1FrU8qx88fbz3KIzzlIZPdX7knqfxT91GmJUuS5Y2lc24jgH98kpBVy7gFpzjZz2
	 8E0EjWP6iIHx5WBRLLdDlIq1UGlixYmUAlGuFKjzyNAzBGj+rxf9SHJaILIKmCUzgUVZA
	 +VMVrjnYOPB/rxOm1o7VwBtWX3OH4rQi0M05KoaL6jLuThHeCoZQYI0UEApitNwUJu5Pe
	 ipthDW2Dtxw0yCKkioKHJ1BkE26zsqP0rt2MELh/FmGX46G0Esqg/37R6DWSMd5DhuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nWX7L/vfq2Rytf3WSE6YN/dbqkwF6VmwKsZCDPEzGug=;
	b=V6HZJG/QlDMwp2/Wl7T2LJyRa/XGGN61eVCIWHG6rgKm3838hsA9kbWhGafgiviur3bV
	 mF5wW9GAG2Dc5K1JSP0PsP8Dmj0WbwAzN0f7D1t7yFmS0R183ydSe+b4z+p2SPL50FFxP
	 R698l9TyjSfKSm12yMALC+rE2v0vrDgjq4YDfaJFo7U/HBj6cxK6W2TxyLvBaihrHPy/U
	 iaZOyhYLna3ZZlDwJZPZLqAgh0KYAyh7JK5qNjcpKPOj0vUbPPcmLULVwh0Tt+fAVoCRh
	 vdeabmzMo4A5gYyebK7apQsYT7QsJmWAYN9A+r4Tw6MdtALrzBCa0/Zug1km9rR11/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X6wmFk0C;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78654606A325
	for <linux-samsung-soc@vger.kernel.org>; Sat, 12 Dec 2026 03:54:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78654606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X6wmFk0C
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f1a4443407so7074375ad.3
        for <linux-samsung-soc@vger.kernel.org>; Fri, 11 Dec 2026 19:54:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797047687; x=1797652487; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nWX7L/vfq2Rytf3WSE6YN/dbqkwF6VmwKsZCDPEzGug=;
        b=X6wmFk0C8eY98ugUCP8dcnkw43eKfWPoBjOb9gxASwFfSldwwA9EwtHtbmPWZnk5wc
         XET/AJcFuL38GmQnqaz+c+Hq1eFCMBf4lyWo3EF4BFuU63vKzEFga9tOBt29rGUbJx/S
         wRfY8haPnII6zpdpobiUdrDRjXMo/kD8Tg1bDfZVCiAmlhkJpBtDAWVZyJ153g8tiMNi
         rSDqIKYdAAL5cu2BDotFbwCYogbs76JlSG0FYW1gLz7TLsW04FAiZjK15dIekg32NdfW
         In60wEN1gGmDAY8e0Zije3Iuyf5lA70+wZK8DvSFRq9l8vn1LxHmjcwOrazlzSvvfvHP
         rJtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797047687; x=1797652487;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nWX7L/vfq2Rytf3WSE6YN/dbqkwF6VmwKsZCDPEzGug=;
        b=0bG9b7/kYYHxMeulr+0JEziKSNz0PZKedB+wtdU+c6kLo3psrXXIB1u8mtbFLDYE0h
         GSitEeMq/RHLfuvh1q7z6mXuBd8OVzEb4F226H/PlzlaBb1v9OFO0t5RlsoP4gCVU/8q
         ZPZPtUWWQv4UyEW/72r5SUQpfZQqJOBlrep7rU0oWiNj7Vaha7TGjRIs2PAzpH/gqLDI
         smpJ4D7gZ51RIZO8ufqBQR8NaFD+g2I1PqsIzvvK93jLc5eCaYxPU7tPpqSSjxAlCbdc
         yaxEU/RPyK0CyPMOrYecS6tM9ueyNPzQiCAxeVtBdTJ8h/gfteqASHSmzVRYmZ4Xjc9a
         oAUQ==
X-Forwarded-Encrypted: i=1; AL+hErFs3hj+lx7BygAyf8k1QUGxoYsfWuoPt6qEZyzRXGzQFO+GjfwPCsqhTeMT0zPTCNEBjJbXH3OtQfS+lYtpNoUMjA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHIt5Yo0cY1o8Gk4iZtqUM1H3luOJ+ypJf6TLwugIxmv/2i4WSW
	l0sqE9yRuTcns91rkL7X2n6nQ0tZ9NII75b2v5x5d5ohQc9oi5dL4z+v
X-Gm-Gg: AZFdTZerRzMqxPHbjn8Q9fQFkw3n36u4NTFwQFkeiUSTPtWxYUY/fsYk9S6TCageZHL
	u7mUUjyREXbWzSXnv0y5MmwYzC8gTaMC2SO9SfLWv1TvufYkTO0Z7WUbKKEBfqfCTNIeWu5kmOw
	DgeM1lUHuzVED/5xrzXVauI6IGneosR0Ji8ZngOr5euOIV4sWpPWVvalj9d/WzrgmjPF53IFl0u
	kZZ6S4W/g7dmk/3YSOBcMZxGwrIuQlBnmOWNsrIKN1WAQfHiBiiir7+BJkgxOCNi2J/aygxWa6L
	4w+qJAPutGZ4ohFNfOA9L1IrWxks8WJmOFfV6l5hQZIod35UJGI86B0BgF17YNkQuvHKIBMQW+Y
	ZrmVXk2nQAguY1kY0jZh+5vl1bXnpAri19GXL3RHRNHwWSR3kCFI8Cgv9ZJg+oyrghoROVDdiXl
	jhMwZVI3AvnEt9zBGTaGQsy3v4rjHGOCmc9s2gRDKzWXtaapKKj0lQZYJja0uZ0NjS97Ca6rRD5
	pcKARESWFTjkZgGUcGIctzo88+KCjRnbQf5pIo7SS4lcfvTrm5CPcMcmsPdRY6Gi32dw250nzjn
	TxHugBp0AehQ59S9MrggeIV3J5vq0VDX1ACbR5wU1ug=
X-Received: by 2002:a17:902:7890:b0:2f3:fee2:53dc with SMTP id d9443c01a7336-2f47b7e94famr32008735ad.13.1797047686778;
        Fri, 11 Dec 2026 19:54:46 -0800 (PST)
Received: from localhost.localdomain ([114.203.237.180])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9760e5sm30209655ad.12.2026.12.11.19.54.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:54:46 -0800 (PST)
From: Young-Jun Hong <nirvanahyj@gmail.com>
To: 
Cc: Young-Jun Hong <nirvanah@nirvanahyj.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Joerg Roedel <jroedel@suse.de>,
	iommu@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] iommu/exynos: Unmap freed LV2 tables in lv1set_section()
Date: Sat, 12 Dec 2026 12:54:35 +0900
Message-ID: <20261212035442.4048322-1-nirvanahyj@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Young-Jun Hong <nirvanah@nirvanahyj.com>

alloc_lv2entry() maps newly allocated LV2 tables with
dma_map_single(), and exynos_iommu_domain_free() unmaps them before
freeing the memory.

However, lv1set_section() can free an empty LV2 table when replacing it
with a 1 MiB section mapping, but does so without first calling
dma_unmap_single(). This leaves a stale DMA mapping behind.

The freed memory can later be reused for another LV2 table and mapped
again, resulting in duplicate DMA mapping state for the same address.
With CONFIG_DMA_API_DEBUG enabled, this shows up as warnings such as:

  device driver tries to sync DMA memory it has not allocated

On Exynos5422 this warning was repeatedly observed during GSC buffer
allocation tests. Tracing showed that the same LV2 table memory was
mapped, freed without unmapping in lv1set_section(), and then reused
for a different IOVA.

The current ARM dma-direct implementation does not perform cache
maintenance for DMA_TO_DEVICE unmaps, so no functional corruption was
observed. However, the missing dma_unmap_single() violates DMA API
lifetime rules and leaks DMA mapping state.

In GSC conversion tests, the warning count dropped from 240 to 0 after
adding the missing unmap. A debug kernel with DMA_API_DEBUG enabled
reported no DMA API errors, and the same test workload also completed
successfully on a production-configuration kernel.

Fix this by unmapping the LV2 table before freeing it.

The code and this changelog were generated with Claude Code (Anthropic),
a coding assistant; I designed the experiments, reviewed the generated
changes, and verified the results on hardware.

Fixes: 5e3435eb7e1d ("iommu/exynos: Remove ARM-specific cache flush interface")
Signed-off-by: Young-Jun Hong <nirvanah@nirvanahyj.com>
---
 drivers/iommu/exynos-iommu.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iommu/exynos-iommu.c b/drivers/iommu/exynos-iommu.c
index 0bca3662fdc2..0d2e2a7986bb 100644
--- a/drivers/iommu/exynos-iommu.c
+++ b/drivers/iommu/exynos-iommu.c
@@ -1182,6 +1182,8 @@ static int lv1set_section(struct exynos_iommu_domain *domain,
 			return -EADDRINUSE;
 		}
 
+		dma_unmap_single(dma_dev, lv2table_base(sent), LV2TABLE_SIZE,
+				 DMA_TO_DEVICE);
 		kmem_cache_free(lv2table_kmem_cache, page_entry(sent, 0));
 		*pgcnt = 0;
 	}
-- 
2.47.3

