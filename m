Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797286404;
	b=rUb91TCk6+mtiPClDA2Ka+MfEwR4moP45gnWjrw6At0qZybZcNi1JXD3UmmKZJvAX22p
	 Oe58v9cWSnCnrw6OnEbH6WakLeHN1btqIvByc14hbGCLh80DwU+2JbeVtFqq5J4ccGxnx
	 MZCnC0wKZE1mHL0nH8TsPXcgCg48DpRvHKPRHTcAqvjeFQEtakoVn3SslSU8uxBI5aePL
	 WguBs1O/N1Lvf+Kz+bpmL1zOtGdgcCQ/Qt1naEBue+oUfWs1QBra40AVGpBV9HJClT+CK
	 upvyUMZo8L5QDMXA3Av5POdfXhtr4V+COmcljWdMrROCTmlEDWIRpY88bbBx4MK4jmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797286404;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:DKIM-Signature;
	bh=os5kNroNBMiiWtqfN0Zqey06ETSNFAVQno1r2F12dYk=;
	b=OrxdzyJtdFwzbIu0Ea9Wo3zF0YhnYWpUtLxtIZ71/WFgLeEOCujDyAIjHg+VkmY2/sdd
	 0RrmLI6QJJqqzteJTI73SiBQcrw92/wvkUwjh+my+tnRsSmxt6N7vnFpUzUPnw4Ksd9Wh
	 u/bMnjuHzdVxZ6ZlGGhL/aL7lDkm5Jd4dWXT3uf39jOMvhFpzx6yGwo1nFVB4wUoOKwoc
	 QGJnGxvd1TMmLyx4u3ARRALmjSvi8sqPB/qyITyLI48vl7mWvBV/6RPBnmP8UnZ5PEcfg
	 2wJbnMPxiwWyNpX61paBb0c6O/4oiP4J7HISYNbjOWJO8nibd1DmIepvj/NNX7imGGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b="fSzUJC3/";
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06BA6606A31D;
	Mon, 14 Dec 2026 22:13:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06BA6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=fSzUJC3/
Received: from [192.168.0.21] (ip-095-090-243-030.vkd79.pools.vodafone-ip.de [95.90.243.30])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 5ECCB4C5E4F565;
	Mon, 14 Dec 2026 23:12:56 +0100 (CET)
Message-ID: <9d7ecfe9-c436-4b6f-ba50-b8d80a7b628a@molgen.mpg.de>
Date: Mon, 14 Dec 2026 23:12:54 +0100
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/2] Add USB support for Exynos7885 and enable USB and
 FG on gta3xllte
To: Umer Uddin <umer.uddin@mentallysanemainliners.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Peter Griffin
 <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org,
 Henri Ommer <henri@ommer.net>, David Virag <virag.david003@gmail.com>
References: <20261125-gta3xllte-usb-battery-v3-0-2ef962bf5423@mentallysanemainliners.org>
Content-Language: en-US
From: Paul Menzel <pmenzel@molgen.mpg.de>
In-Reply-To: <20261125-gta3xllte-usb-battery-v3-0-2ef962bf5423@mentallysanemainliners.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1797286377; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=os5kNroNBMiiWtqfN0Zqey06ETSNFAVQno1r2F12dYk=; 
	b=fSzUJC3/W4r9pwRFEmU99Zi78iPLK0pcMx8FRRhhmD/r7PT+7aCuDh8eh7UIwPCQcSjbe3fnYw3j
	LnEpyiq4qqP1xP2avUaJkFCgxTFFyWN2YKr/vWe4ctEbxm6UEGZwxlJIHW74FKIl0e92dZ4UD/WxK8
	nOK10KRubagbMIiuKZRDVCmyH/vQH4nbMLiPbzO4gpDvuSKfdE1ScU9L57MOvYzY5RX5wTHBX/QcCb
	YyXXXwmoeM/dwTaduiSPSFiQuUjCMkF0uem2NpESaSC8ifwaDTMPDGLq7CCcto72K2PBkYeg52v/VA
	45JfGcW2u3KH8hnGfffH/PV034s4kh2w==

Dear Umer,


Thank you for the series.

Am 25.11.26 um 17:12 schrieb Umer Uddin via B4 Relay:
> Hi guys, this patch series enables USB and FG on gta3xllte. All is tested.

I do not have the SM-T515, but its Wi-Fi sibling, the SM-T510 
(gta3xlwifi), which has the same SoC, S2MU005 and battery. I booted 
exynos7885-gta3xllte.dtb with both patches on it (next-20261202 with 
David’s USB v3 [1] and the .n_phy_cfg fix from my reply there, through 
uniLoader; the only additions to the device tree are the bootargs, with 
clk_ignore_unused and pd_ignore_unused, two reserved-memory regions for 
the bootloader’s log buffers, and a test log console):

- USB: the gadget enumerates high-speed on a host as an ACM + NCM 
composite, and an SSH session and a TCP transfer of 256 MiB (275 Mbit/s) 
work over it.
- Fuel gauge: s2mu005-fuel-gauge probes on 13830000.i2c and reports 
Charging, 4259 mV, 560 mA and 93 %. LineageOS on the same tablet, two 
minutes later, logs a raw state of charge of 93.0 % (shown as 96 %, 
scaled with capacity_max 960).

For both patches:

Tested-by: Paul Menzel <pmenzel@molgen.mpg.de> # SM-T510 (gta3xlwifi)

Our gta3xlwifi DTS carries the same nodes, so a common 
exynos7885-gta3xl.dtsi seems natural; I’ll write about that separately.


Kind regards,

Paul


> DT changes were tested with make dtbs_check W=1, and the dt styling check
> scripts with --mode strict flags, both of which returned no warnings.
> 
> Please note this patch now depends on David Virag's changes for USB[1].
> 
> Best regards,
> Umer
> 
> [1] https://lore.kernel.org/linux-samsung-soc/20261125145458.2594179-1-virag.david003@gmail.com/T/#t
> 
> Signed-off-by: Umer Uddin <umer.uddin@mentallysanemainliners.org>
> ---
> Changes in v2:
> - Drop patches that are being picked up updated and corrected by David
> - Link to v1: https://patch.msgid.link/20261119-gta3xllte-usb-battery-v1-0-0cf5f763522e@mentallysanemainliners.org
> 
> Changes in v3:
> - Change dependency link
> - Move define maximum-speed on board
> - Link to v2: https://lore.kernel.org/linux-samsung-soc/20261124-gta3xllte-usb-battery-v2-0-80bdcb1753bb@mentallysanemainliners.org/T/#t
> 
> To: Rob Herring <robh@kernel.org>
> To: Krzysztof Kozlowski <krzk+dt@kernel.org>
> To: Conor Dooley <conor+dt@kernel.org>
> To: Peter Griffin <peter.griffin@linaro.org>
> To: Alim Akhtar <alim.akhtar@samsung.com>
> Cc: devicetree@vger.kernel.org
> Cc: linux-arm-kernel@lists.infradead.org
> Cc: linux-samsung-soc@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> Cc: Henri Ommer <henri@ommer.net>
> Cc: David Virag <virag.david003@gmail.com>
> 
> ---
> Umer Uddin (2):
>        arm64: dts: exynos: exynos7885-gta3xllte: Enable USB support
>        arm64: dts: exynos: exynos7885-gta3xllte: Enable FuelGauge support
> 
>   .../arm64/boot/dts/exynos/exynos7885-gta3xllte.dts | 56 ++++++++++++++++++++++
>   1 file changed, 56 insertions(+)
> ---
> base-commit: 7ed7d0761cca220e521c66f87b48def6c5a8edf7
> change-id: 20261125-gta3xllte-usb-battery-a87417f69267
> 
> Best regards,
> --
> Umer Uddin <umer.uddin@mentallysanemainliners.org>
> 

