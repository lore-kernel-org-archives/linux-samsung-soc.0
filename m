Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047743;
	b=gnF3MqbP1tD9hWr/QpVu67IFv7Y9VutJzn1iTENmTGY3GknzIPs5Og3bU/CwP/i7itVO
	 6PFZcbnn9ZrevQmA9Mank3JlflcpmKlY44vwdRUGcV327m3tot7/JOkUlgzocS7/SZNqJ
	 utjfXvu1G1nx9TvXVEh+M/ZVjFDZK2CIwH113ACIeHfVg1koi3XvR86FkWBjXfpvTu6lP
	 +FTUlRl2a8yCxTq0YKLBuRwIZO1LEy2WkXz4JGskjjw8HEqjHecVsqpmVRer5UFblIjPl
	 dVDBiZHERSLvwwzF18qWB9mkr3JcatfK60tSvuX3AGqNRdJQ1mycho7DSUvZpZf1roA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x/JjkYfAs+rTKLVjVGozoQ3MBheRfnljoWb7UDFziWo=;
	b=RlJgjjdmxMqk7d4n6fWdFPcDCEQlu1z1+BkzDDX/rl9RX+UM1kB/pBODAu14NVg48Lz+
	 N1kphybGH4HOJ8fbwqvpW+NO94cFQYGn2UGSJsDx6LrsY+ut2dB37DBBxyVsg66zAZ+Nl
	 RP+05+bmMI+zAE8DoYrzJeDBgF1ggFUXqnCRtiWAvzoXQQUCBTHUsdyUM6z2l7MCRxTRk
	 x/NRkBNfXS6K4aMx9Atpm2SvuLMqz/wVjVYYpoYX3hWyIj2/nLggHqs6LkrJf0ac5Iu4d
	 L9HhAELUT3NXebIPGs0FF9PahE4yfXPP8poofiZuiBkmKbZsEVoXpSuaybqrrQpL48w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VUnuPmUa;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 027F3606A325
	for <linux-samsung-soc@vger.kernel.org>; Sat, 12 Dec 2026 03:55:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 027F3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VUnuPmUa
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1a3c08d6928so1929004c88.0
        for <linux-samsung-soc@vger.kernel.org>; Fri, 11 Dec 2026 19:55:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797047742; x=1797652542; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x/JjkYfAs+rTKLVjVGozoQ3MBheRfnljoWb7UDFziWo=;
        b=VUnuPmUa8MFwAsYwl7ohprY5vBfAUJeK/BMo4lPe7BmDRnWkmjfRxsrmFL0XSeic8N
         mXc1wS4KvAHXGdgfomSgXeN1LKZUeaLt1SPvOYt5AsB0B0o9Va8uJnZSw/jPWnS66Qrt
         Bn20RRsF93KLMQDyZdSjifog/qo6bZdwKomUUdRpcsNau/Y3BbvZpy7DySlHXjjM6s0A
         dvZ9aDGph0ccSh05oJtFpRi9ZXpsxmk6ddcoA4jvXuaQm24ocC57jY/58rOj2z1gotNf
         3a8ffljELqYg9/1TXLbP/PtLZxDhy3oL/FFkSDTt8m3hOO7kPY6rXiQ9Olotzti1QlJb
         871Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797047742; x=1797652542;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x/JjkYfAs+rTKLVjVGozoQ3MBheRfnljoWb7UDFziWo=;
        b=zjwUaGIMurR/FKy9fS6n8QRhbjRaPdvVg+nwR5P6LycBJG/XyNxnDRd5bA+syZ5z9U
         swvJ8t2cci1tfvI8R9v+JLmLihCiOJiVFtztI5t5I53HcYLIy94HeYOb6/MBTkvvZSGR
         xbSllQXAKFDFmXd5k/blYNTRI9nKLRDvxtVFXPUygkCWX0AuXhxmIbOgR/Qe28KD7zS7
         E3qL/Qd6C+v82ZvS2Pg05QwWZ5P7/sTlRwrRhCtIT0sM6+DYB0hYQJFK8jxRvttnS4WK
         XEr/WE4VcTQ7KdlSFWxmxk3+z7uvh6gDnMqvaq7Mz66CVsA2gEgVrNn9fEjHvC0ni+CM
         0WGA==
X-Forwarded-Encrypted: i=1; AL+hErEu+WfdYh/JZh16eihwDTu9Yk0oERT1ntNe65xiyIBjbtAVA5zG9p8AR01VJZdio0UmjHjpgA8T16FP/bRHohqFgQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Fozn+OKFmKfVjjRKoD6ZC8WJz80tgPISIW8qcyEWRqAE00OoH
	FJ5lkjLiOazFJzuRpYWzOfcoM48gQjb4GEl4weamXb5etoEb7Fz1EzJw
X-Gm-Gg: AZFdTZfrYL3n7hdBUWMYdogPwutZNRrixt1t8EGj8ieB24vaIDQdQ2ZesVJVx8fSweb
	h/IPzJT2bQCdD0plG1b3nJBRtHzo7WCCz2PQQ/nLEBS8c6RN1qT5UM2AyxLToxf0WW112Bd+ZyY
	0kIJQuoWkHPbXdDLljOG2OpEKWrlz7xkXdMxoMt0GfpgLPxZNmTZQzuEWNBjaihOSkoFIDUSoQn
	1A97ksmeRIWqK1ndRQ21FnIN/XZpFW1zruW4i4mBtfRBDcWuiKC70gkU0/p96JKHfcd+JAoWa8B
	QDQ7A9iLvba9UnKJSvxvU1vjVZC/5SbhhC3nI1ZV90LCHUXCInUZc+Dib3VhDV2j6YIloSiFVuE
	8BTqmdgVITLF/hJfNM+jrNcAV53pL65RMQ9TxL5QRRxLySx1nBEsDqxh4NCIKkdNO0CTOIzavPm
	yp3zQqFGXPqYIghtwx10LUUJCAoEXrS6JEHa1i5sukuczWIGHz5o3HhJ3Op3OVYsHTwJW+3fzbN
	KTfmV7/f8PxsW3TiEp4LlXBgkrDw49eT8jPR46CegLQ73/HqEIYAQljaRh8AuWhhO/bJrkF9tiu
	/uMh4yWpz067e1i7jPOYhz7Mxd49u8fNV13eSROeuD9h+Jm7vYvh8qm9rlPYVUYO
X-Received: by 2002:a05:701a:cbc4:20b0:1b2:32e1:3bb4 with SMTP id a92af1059eb24-1b621b58078mr462387c88.18.1797047741902;
        Fri, 11 Dec 2026 19:55:41 -0800 (PST)
Received: from localhost.localdomain ([114.203.237.180])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622149410sm1918132c88.10.2026.12.11.19.55.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:55:41 -0800 (PST)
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
	iommu@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH] iommu/exynos: Handle PAGE faults on v1-v3 SysMMUs without fault handlers
Date: Sat, 12 Dec 2026 12:55:30 +0900
Message-ID: <20261212035537.4056442-1-nirvanahyj@gmail.com>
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

Several Exynos media and graphics drivers use SysMMUs without
installing an IOMMU fault handler. On v1-v3 SysMMUs, a PAGE fault from
such a device currently escalates into a system-wide panic.

On Exynos5422 this was reproduced on the v3.3 SysMMU at 13e90000
during 1080p-to-720p NV12 conversion. The immediate cause was a GSC
buffer-selection bug, which is fixed separately, but the resulting
PAGE fault still panicked the entire system.

Simply leaving the SysMMU blocked is not sufficient. About 45 seconds
later the system reports failed GSC power-domain shutdowns, then stops
making progress until the watchdog eventually reboots the board.
Simply unblocking it is not sufficient either: in our test the fault
was raised again at once (the log rate limiter suppressed 82
messages), and the board again ended with failed power-domain
shutdowns and a watchdog reboot.

Instead, install a scratch mapping for handler-less PAGE faults on
v1-v3 SysMMUs. The scratch page is initially zero-filled and writable.
Faulting reads and writes are redirected to this shared page.

After installing the mapping, the handler invalidates TLB state,
clears all pending fault bits, and unblocks the SysMMU. Clearing only
bit 0 is not sufficient because a later bit 7 interrupt can trigger a
synchronous external abort when the fault-address register is read.

To keep the fault path usable from interrupt context, the handler uses
only a trylock on pgtablelock and allocates second-level tables with
GFP_ATOMIC. If trylock fails, the SysMMU is unblocked without installing
a mapping and a later fault retries the recovery path. When a valid
mapping is later installed for the same IOVA, the scratch mapping is
replaced and all client TLBs are invalidated.

Testing was performed on Exynos5422 using the original GSC fault
scenario rather than synthetic fault injection. After a PAGE fault,
the output MD5 matched the pre-fault result in 12/12 runs.

Correct replacement of scratch mappings was verified separately. A
fault-free conversion completed successfully after overwriting a scratch
mapping with a normal mapping in 3/3 tests, and an instrumented test
kernel observed 81 scratch-to-normal mapping replacements through the
DMA-IOMMU path, plus 20 for 1 MiB section mappings made directly by a
test hook.

The implementation also handled simultaneous faults from GSC0 and GSC1
while GPU workloads were running. On a debug kernel containing the
final implementation, lockdep and DMA_API_DEBUG reported no issues
while handling the reproduced GSC fault scenario.
In separate stress tests using an instrumented kernel, 1691 handled
faults completed without atomic-context, RCU or BUG reports. One
lockdep warning was observed and triggered by a dma-debug report
that the accompanying DMA unmap fix eliminates.
No slab leaks were observed and 12 module reload cycles completed
successfully.

The fault remains visible through a new ratelimited dev_err() report,
rather than terminating the system.

This approach has limitations. The reproduced fault came from GSC on a
v3.3 SysMMU; older v1.x/v2.x and v3.2 implementations share the same
code path but were not tested directly. Device detach scenarios were
not tested. Validation was performed on a 6.12.55-based kernel, while
7.4-rc1 has only been build-tested.

The scratch page is also shared between devices. As a result, data
written by one bus master could be observed later by another bus
master, creating a potential information disclosure issue.

The code and this changelog were generated with Claude Code (Anthropic),
a coding assistant; I designed the experiments, reviewed the generated
changes, and verified the results on hardware.

Signed-off-by: Young-Jun Hong <nirvanah@nirvanahyj.com>
---
RFC questions:

1. Is avoiding a board-wide panic for PAGE faults on handler-less
   v1-v3 SysMMUs an acceptable direction, or should such faults remain
   fatal?

2. Would it be preferable to require individual drivers to install
   fault handlers instead of providing a generic fallback in the
   Exynos IOMMU driver?

3. The fallback uses a shared scratch page. Data written by one bus
   master could later be read by another bus master. Is this acceptable,
   or would a different recovery mechanism be preferred?

4. If the overall approach is not acceptable, what alternative would
   be preferred for systems that still use devices without fault
   handlers?

 drivers/iommu/exynos-iommu.c | 113 +++++++++++++++++++++++++++++++++--
 1 file changed, 107 insertions(+), 6 deletions(-)

diff --git a/drivers/iommu/exynos-iommu.c b/drivers/iommu/exynos-iommu.c
index 0d2e2a7986bb..93078c6f58de 100644
--- a/drivers/iommu/exynos-iommu.c
+++ b/drivers/iommu/exynos-iommu.c
@@ -579,19 +579,87 @@ static void show_fault_information(struct sysmmu_drvdata *data,
 	}
 }
 
+/*
+ * A master whose domain has no fault handler cannot recover from a page fault:
+ * stalling it (the System MMU stays blocked) hangs the bus when its power domain
+ * is turned off, and plain unblocking faults again at once. Map the faulting page
+ * to a scratch page instead, so that the transaction completes. The page is
+ * zeroed once and shared by all System MMUs: data a master writes there stays
+ * and can be read by a later faulting access. The map path replaces such entries.
+ */
+static void *scratch_page;
+static phys_addr_t scratch_page_phys;
+
+static bool lv2ent_scratch(sysmmu_pte_t *pent)
+{
+	return scratch_page && lv2ent_small(pent) &&
+	       spage_phys(pent) == scratch_page_phys;
+}
+
+static inline void exynos_iommu_set_pte(sysmmu_pte_t *ent, sysmmu_pte_t val);
+static void exynos_iommu_tlb_invalidate_entry(struct exynos_iommu_domain *domain,
+					      sysmmu_iova_t iova, size_t size);
+
+/* Called with data->lock held. Returns 0, -EBUSY (retry) or another -errno. */
+static int sysmmu_map_scratch_page(struct sysmmu_drvdata *data, sysmmu_iova_t iova)
+{
+	struct exynos_iommu_domain *domain = data->domain;
+	sysmmu_pte_t *sent, *pent;
+	int ret = 0;
+
+	/* the map path takes pgtablelock before data->lock */
+	if (!spin_trylock(&domain->pgtablelock))
+		return -EBUSY;
+
+	sent = section_entry(domain->pgtable, iova);
+	if (lv1ent_section(sent)) {
+		ret = -EEXIST;
+		goto out;
+	}
+	if (lv1ent_fault(sent)) {
+		dma_addr_t handle;
+
+		pent = kmem_cache_zalloc(lv2table_kmem_cache, GFP_ATOMIC);
+		if (!pent) {
+			ret = -ENOMEM;
+			goto out;
+		}
+		handle = dma_map_single(dma_dev, pent, LV2TABLE_SIZE, DMA_TO_DEVICE);
+		if (dma_mapping_error(dma_dev, handle)) {
+			kmem_cache_free(lv2table_kmem_cache, pent);
+			ret = -ENOMEM;
+			goto out;
+		}
+		kmemleak_ignore(pent);
+		exynos_iommu_set_pte(sent, mk_lv1ent_page(virt_to_phys(pent)));
+		domain->lv2entcnt[lv1ent_offset(iova)] = NUM_LV2ENTRIES;
+	}
+	pent = page_entry(sent, iova);
+	if (lv2ent_fault(pent))
+		exynos_iommu_set_pte(pent,
+				     mk_lv2ent_spage(scratch_page_phys,
+						     IOMMU_READ | IOMMU_WRITE));
+out:
+	spin_unlock(&domain->pgtablelock);
+	return ret;
+}
+
 static irqreturn_t exynos_sysmmu_irq(int irq, void *dev_id)
 {
 	struct sysmmu_drvdata *data = dev_id;
 	unsigned int itype;
 	struct sysmmu_fault fault;
 	int ret = -ENOSYS;
+	u32 status, clear;
 
 	WARN_ON(!data->active);
 
 	spin_lock(&data->lock);
 	clk_enable(data->clk_master);
 
-	itype = __ffs(readl(SYSMMU_REG(data, int_status)));
+	status = readl(SYSMMU_REG(data, int_status));
+	itype = __ffs(status);
+	clear = 1 << itype;
 	ret = data->variant->get_fault_info(data, itype, &fault);
 	if (ret) {
 		dev_err(data->sysmmu, "Unhandled interrupt bit %u\n", itype);
@@ -602,12 +670,28 @@ static irqreturn_t exynos_sysmmu_irq(int irq, void *dev_id)
 	if (data->domain) {
 		ret = report_iommu_fault(&data->domain->domain, data->master,
 					 fault.addr, fault.type);
+		/* v1-v3 PAGE fault without a handler: use the scratch page */
+		if (ret && MMU_MAJ_VER(data->version) < 5 && itype == 0 &&
+		    scratch_page) {
+			ret = sysmmu_map_scratch_page(data, fault.addr);
+			if (!ret)
+				__sysmmu_tlb_invalidate_entry(data, fault.addr, 1);
+			if (!ret || ret == -EBUSY) {
+				dev_err_ratelimited(data->sysmmu,
+						    "%s: unhandled fault at %#x mapped to the scratch page%s\n",
+						    dev_name(data->master), fault.addr,
+						    ret ? " later (page table busy)" : "");
+				ret = 0;
+				/* the other pending bits belong to the same transaction */
+				clear = status;
+			}
+		}
 	}
 	if (ret)
 		panic("Unrecoverable System MMU Fault!");
 
 out:
-	writel(1 << itype, SYSMMU_REG(data, int_clear));
+	writel(clear, SYSMMU_REG(data, int_clear));
 
 	/* SysMMU is in blocked state when interrupt occurred */
 	sysmmu_unblock(data);
@@ -1209,7 +1293,7 @@ static int lv2set_page(sysmmu_pte_t *pent, phys_addr_t paddr, size_t size,
 		       int prot, short *pgcnt)
 {
 	if (size == SPAGE_SIZE) {
-		if (WARN_ON(!lv2ent_fault(pent)))
+		if (WARN_ON(!lv2ent_fault(pent) && !lv2ent_scratch(pent)))
 			return -EADDRINUSE;
 
 		exynos_iommu_set_pte(pent, mk_lv2ent_spage(paddr, prot));
@@ -1222,7 +1306,7 @@ static int lv2set_page(sysmmu_pte_t *pent, phys_addr_t paddr, size_t size,
 					sizeof(*pent) * SPAGES_PER_LPAGE,
 					DMA_TO_DEVICE);
 		for (i = 0; i < SPAGES_PER_LPAGE; i++, pent++) {
-			if (WARN_ON(!lv2ent_fault(pent))) {
+			if (WARN_ON(!lv2ent_fault(pent) && !lv2ent_scratch(pent))) {
 				if (i > 0)
 					memset(pent - i, 0, sizeof(*pent) * i);
 				return -EADDRINUSE;
@@ -1274,6 +1358,8 @@ static int exynos_iommu_map(struct iommu_domain *iommu_domain,
 	sysmmu_iova_t iova = (sysmmu_iova_t)l_iova;
 	unsigned long flags;
 	int ret = -ENOMEM;
+	bool had_scratch = false;
+	size_t off;
 
 	BUG_ON(domain->pgtable == NULL);
 	prot &= SYSMMU_SUPPORTED_PROT_BITS;
@@ -1283,6 +1369,9 @@ static int exynos_iommu_map(struct iommu_domain *iommu_domain,
 	entry = section_entry(domain->pgtable, iova);
 
 	if (size == SECT_SIZE) {
+		if (lv1ent_page(entry))
+			for (off = 0; off < NUM_LV2ENTRIES; off++)
+				had_scratch |= lv2ent_scratch(page_entry(entry, 0) + off);
 		ret = lv1set_section(domain, entry, iova, paddr, prot,
 				     &domain->lv2entcnt[lv1ent_offset(iova)]);
 	} else {
@@ -1291,11 +1380,14 @@ static int exynos_iommu_map(struct iommu_domain *iommu_domain,
 		pent = alloc_lv2entry(domain, entry, iova,
 				      &domain->lv2entcnt[lv1ent_offset(iova)]);
 
-		if (IS_ERR(pent))
+		if (IS_ERR(pent)) {
 			ret = PTR_ERR(pent);
-		else
+		} else {
+			for (off = 0; off < size / SPAGE_SIZE; off++)
+				had_scratch |= lv2ent_scratch(pent + off);
 			ret = lv2set_page(pent, paddr, size, prot,
 				       &domain->lv2entcnt[lv1ent_offset(iova)]);
+		}
 	}
 
 	if (ret)
@@ -1304,6 +1396,11 @@ static int exynos_iommu_map(struct iommu_domain *iommu_domain,
 	else
 		*mapped = size;
 
+	/* scratch entries replaced: drop their cached translations */
+	if (!ret && had_scratch)
+		for (off = 0; off < size; off += SPAGE_SIZE)
+			exynos_iommu_tlb_invalidate_entry(domain, iova + off, SPAGE_SIZE);
+
 	spin_unlock_irqrestore(&domain->pgtablelock, flags);
 
 	return ret;
@@ -1546,6 +1643,10 @@ static int __init exynos_iommu_init(void)
 		goto err_zero_lv2;
 	}
 
+	scratch_page = (void *)get_zeroed_page(GFP_KERNEL);
+	if (scratch_page)
+		scratch_page_phys = virt_to_phys(scratch_page);
+
 	ret = platform_driver_register(&exynos_sysmmu_driver);
 	if (ret) {
 		pr_err("%s: Failed to register driver\n", __func__);
-- 
2.47.3

