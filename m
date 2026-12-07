Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669069;
	b=c67BXtAW64+4qNj0b2zjr0xHfEvG9SF4i66kc+ww4WzRyko/EwEBNehAAfNU4OcG5ygm
	 6JnfrDYfbAt6c0iGOobaZx5SZdq3JJfwTsd4MHCCt2Tn9bz8sUtYU5H5rVxdfnQwGehlp
	 J9RgY/qdXIyqT/wxsdXbWGxar3cGQNxU9Zj+qvyGDH+vs5DFNkrmJG49d4wQB5EtAz9Hc
	 YAb4ykTNuc2DKCt6x9oMqUJb3LaDZKzBN42JK6ruSWmb7iJH2jWT4vWc2adW5hHeec3zI
	 i13kQud3Q3BC5uS5wthG9DKPELJKuoN+5BWqwNYIxmO1uUXsfyy5BapRS/G7PfZml8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669069;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Rs246mszJ++CczOgTG/F9Q9h34BdcYk1kuX36Q1dcr4=;
	b=aMe4ccLNWCz5+WAlSeFBeYj2H+QXzc/QZXZarbhdHxsGCUKHG5YXfrPz+xPVoNqqHijl
	 vwzaXA4mxuuF6MB5Uj5230L4OZWhyc07aIzjUCuGP/Qn4zTtMkGRsmXpZlGWzY/o8bcS4
	 GQDt3swwJ9BRswgsdnBXvWmhQu946K/Ih0wCFmdT8ocMbBUo/OR+DgyZawY8NDpZLFDl0
	 Pjmmqyx2AFPPVpTMVMiY30pC+61BIrQNum8P8SJ96xozEclHo/ItVKHaJnC2Iw2o0HYX+
	 aAFhla6nP4iz5yPf3m2jC93a/JjDsFuiIzxzgHV9QbcmjyasxQSx6fZXf2yUpAMQ5iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DQGcE642;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mox9mlTS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26728606A330
	for <linux-samsung-soc@vger.kernel.org>; Mon,  7 Dec 2026 18:44:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26728606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DQGcE642;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mox9mlTS
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GV50S405732
	for <linux-samsung-soc@vger.kernel.org>; Mon, 7 Dec 2026 18:44:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Rs246mszJ++CczOgTG/F9Q9h34BdcYk1kuX36Q1dcr4=; b=DQGcE642x5ielnhh
	QFcQ9aZsxBytqJ6qmhHrifW3mp9Rusx5eRXwFeO3WAWvZWW7oAri3qC4zgNUNEIF
	zetHukC9ddYex77mOk15LoDHcVyPHtRPSrNTt7+Kh+Pvo/ZaVfUBqsLKeB/VS3BU
	ySYq9yJlGw/tIf3KY0zXUn1pyCQcIJz2tjFsuak+epzzYDQM4ovIH4fdGSXT/tFA
	tBjxUCFLhYkb9e78PSYZmzNvttHoZkFSr/mpy3xW1mK3Fua2rT6bo7eLjbGco4su
	/9iZdUlyKuQ7XkaLagGdTHNaVlf5uO45CL2IM1L0qct6JkrEyonV6hVdjD1BdOaR
	d5dWSg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduewa1g5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-samsung-soc@vger.kernel.org>; Mon, 07 Dec 2026 18:44:28 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f3969a2a7so521244785a.2
        for <linux-samsung-soc@vger.kernel.org>; Mon, 07 Dec 2026 10:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796669067; x=1797273867; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rs246mszJ++CczOgTG/F9Q9h34BdcYk1kuX36Q1dcr4=;
        b=Mox9mlTSaGGlqdDY2eR5G5LaffgsPQK3SBh2424bMJyRtXwRJwyNEBsSRbz4VwG3pE
         YhwPRrFarH4K3IYLJXnN8WVaDY4w6v4E9qg/7QyZS6+d+zhni+ZIV719aGTlHk/x0WzW
         683uoaYiaqR7b8s7T5Ycikr0En7hVbLkqD/zLzTjQgln1ZVpQkSjV1m/ufWeXAAuqzqq
         IUYpQaIZ730SDYLos84SHQ91Fnnu1aD4FKr7cIqHZnPyENKZSQGqyD/MYjUbMV249nW4
         KBhJgqemVGEnOZzLm0D2X0H0Yg6WHxB/U3IFf9Jk2D1CBEP+DrytqkPsVLYFIJ8/iDx5
         xyXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796669067; x=1797273867;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rs246mszJ++CczOgTG/F9Q9h34BdcYk1kuX36Q1dcr4=;
        b=SDCpf+PMDXHpzyCXOKN60ULmKjQxLQzIw8F5QWycIvv1lNfQ6KrnPBIhroCFV2l3Kl
         cTKl7AU4kX9QpSWx/q/0t5yVkcBkbga0uMoXkzIFyrUEecPgwXWZiKvCfMJ3gUHACGzZ
         9hbdgV61mghiSWFRg2SKqN6RXKyWW13ix8EimyWP8BX/JRFdzh9sT7PqO4bQW4bHL+Hz
         c7JTL/fLNbKtIxx14UGicIen/14YuuMohDUgMiFiyZRR/UxL158wuPMcoEWluwYk3qB1
         1CpQy7W/0+5u4lt2X43kDo62BVgN+wHxYoYUx6WJM8Bmc8YSIAM8qUDzynyXeQanofQW
         yjvA==
X-Forwarded-Encrypted: i=1; AL+hErGLl34D/GSgeYv20amJRo7dk1Qven4usT/hVvBAjEFQ7XH5Brjmrj8y4A34xqSmlmzkjpoMGH4TZaAC/fv5GXPstQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/QFnZNvs/KLcYFM3k+8NqdjGavDIQhKZzwsltrjkoMTlOpxGq+
	s62+oSE2A0z2DI1po9kPEY1OlS/Qzph//S6WXx0ZuRe1Za6JcjZrTlQ5F5mAw2AjFv3ex3mu2b0
	RLxiPZubNoxz7Rjl4yRy2FBUPc4hCtBIBAmwdrftVK4C0KfI9eUWYxhKierpatZv0kRRwg4dV0w
	==
X-Gm-Gg: AZFdTZe5578twigqsxHWP5Gr4/IXuUT+NOK8ezU+CAV/od3U/Zt3VSpsnBVJgL/Dggh
	iYPQ70O1HXHnXbCGb7odtxcW/kaBw8yk3f7N+cPj7cmubGx9SzdW1+npjPEbYfbljATqN/CFe5t
	Tr7ha9Zik/Lkap/fGhd3NiJFGkWzAbjJhJf5JaCIwPmOh4mQqx4HX6pFA0LCf0W0LGdPfH+MBp7
	UUzkA0ZIh0b4GuITJqqSkyPq66smRgum9Jj9m7D7MjXLjsczBM5SbDNkkApwCiA2o5zpg19TX4e
	YEJ1oJt8gvLkcvAqFJ+k0NL45tAa8+itXgZixa30KQhZXGsooBAnTF6h9l/vEyYPoVix0RxlVaF
	QOZdrCzNBQpqXt+vcDfTpOvi4rItN1yNJjf/g0cAVqr9E2BfeZR/5itUh2G+eAmPbUA7vMkH/GU
	MsTZLFmMdYyUb+PDFBJ+QHyGdp6niCi1ddbCFJETL8BdHO5AmoKaVfpHDfTPra3O25fL+gOaM3Q
	gCf94kHe4F3Epe1Cgw0pj9j1LAm1/cJ7emddbRcyA==
X-Received: by 2002:a05:620a:261b:b0:93f:2d10:ea49 with SMTP id af79cd13be357-94a82dee1e0mr1690792585a.45.1796669067471;
        Mon, 07 Dec 2026 10:44:27 -0800 (PST)
X-Received: by 2002:a05:620a:261b:b0:93f:2d10:ea49 with SMTP id af79cd13be357-94a82dee1e0mr1690780585a.45.1796669066747;
        Mon, 07 Dec 2026 10:44:26 -0800 (PST)
Received: from ?IPV6:2001:1c00:c1f:2c00:fa97:33f5:8404:56d6? (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5560a98be1sm111023866b.7.2026.12.07.10.44.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:44:25 -0800 (PST)
Message-ID: <2df09fd4-179f-405c-b3fd-6471978ee0b9@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 19:44:24 +0100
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
From: johannes.goede@oss.qualcomm.com
Subject: Re: [PATCH RFT 01/19] ACPI: LPSS: Pass struct device * in clock
 registration
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
        Ryan Chen <ryan_chen@aspeedtech.com>, Joel Stanley <joel@jms.id.au>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Andrew Jeffery <andrew@codeconstruct.com.au>,
        Billy Tsai <billy_tsai@aspeedtech.com>,
        Tan Siewert <tan.siewert@9elements.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Taichi Sugaya <sugaya.taichi@socionext.com>,
        Takao Orito <orito.takao@socionext.com>,
        =?UTF-8?Q?Duje_Mihanovi=C4=87?= <duje@dujemihanovic.xyz>,
        Andrew Lunn <andrew@lunn.ch>,
        Gregory Clement <gregory.clement@bootlin.com>,
        Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
        Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>,
        Abel Vesa <abelvesa@kernel.org>, Peng Fan <peng.fan@nxp.com>,
        Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Santosh Shilimkar <ssantosh@kernel.org>,
        Martin Tuma <martin.tuma@digiteqautomotive.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>, Lee Jones <lee@kernel.org>,
        Jiawen Wu <jiawenwu@trustnetic.com>,
        Mengyuan Lou
 <mengyuanlou@net-swift.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Linus Walleij <linusw@kernel.org>,
        Thierry Reding
 <thierry.reding@kernel.org>,
        Jonathan Hunter <jonathanh@nvidia.com>,
        Geert Uytterhoeven <geert+renesas@glider.be>,
        Magnus Damm <magnus.damm@gmail.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        Chanwoo Choi <cw00.choi@samsung.com>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>, Nishanth Menon <nm@ti.com>,
        linux-acpi@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
        imx@lists.linux.dev, linux-media@vger.kernel.org, mfd@lists.linux.dev,
        netdev@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-tegra@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
        linux-samsung-soc@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
 <20261207-topic-clk_chore_nulldev-v1-1-c6e928b44ea4@oss.qualcomm.com>
 <axbjbUXrdCii_0qs@ashevche-desk.local>
Content-Language: en-US, nl
In-Reply-To: <axbjbUXrdCii_0qs@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2NCBTYWx0ZWRfX4KjO7Vhr5agS
 cds3yN6ClagUJ3OxXhjGiLyPz8xFqkdQj6G+iA5tdYiyUoM6YhoQTHSWKXwIaKTy3wCza4u2/KP
 YVfA3qEDhm5ERIrQJlkx+nM+enVqckR4ARNVPI04Xx3sDavK/QaMj3eXCvzr7tjIK7MpH0Wcdmk
 4fB1qp/Ag93wDIPpLunWw8MRJ7G9uE0mozK5xfm1Sb+at211p9lo9i812vok2tVadEaXnAWoE2Q
 0lV1qT4hmqh5mbQSrIdXldok24b1TtUxR+oUQXSJLPAOnROM5x57e9q9v5g5f57lQfJ53g43Ua8
 SEJRbJaf/HEEEUJedtdPilhk3eqC+9pN1KCcApwNw8HWTEnL+LV8bXG8k7lQKZow3CLIRBzdstB
 P8NDuWBR1OFzNZxvBZdfcQAuWZWIA5eK6PNpAr00KAlI841Lc3R91nIBir9YS2dxXvoF3VdURj6
 pibkpnYqWhmyFfj7d0g==
X-Proofpoint-ORIG-GUID: e5aeRFGugKOAzNCIqKe2k9IVSQtel8_4
X-Proofpoint-GUID: e5aeRFGugKOAzNCIqKe2k9IVSQtel8_4
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b16fe8c cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=cVjT5PipJKXvpAtJYvsA:9
 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2NCBTYWx0ZWRfX1A7I5wRynE3f
 fjht5qA8JMLSjL7mY85kO4m3zqru1PXnN6DpWRr2awk4WwM3CQdU+XgsqFOrT4eTXd22qd3ndxM
 Z1buNAexE6i+I8hZTTpAdHEgEvVvQ1I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1011 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070064

Hi,

On 7-Dec-26 17:48, Andy Shevchenko wrote:
> On Mon, Dec 07, 2026 at 05:40:38PM +0100, Konrad Dybcio wrote:
>>
>> Clock registration functions allow the clocks to be associated with
>> their provider, e.g. to track their runtime PM state. Pass the nearby
>> struct device ptr to enable that.
> 
> ...
> 
>> static int register_device_clock(struct acpi_device *adev,
> 
>>  	prv_base = pdata->mmio_base + dev_desc->prv_offset;
>>  
>>  	if (pdata->fixed_clk_rate) {
>> -		clk = clk_register_fixed_rate(NULL, devname, parent, 0,
>> +		clk = clk_register_fixed_rate(&adev->dev, devname, parent, 0,
>>  					      pdata->fixed_clk_rate);
>>  		goto out;
> 
> I'm not sure about this. I think for pure ACPI device we must have a platform
> device as physical representation. ACPI device per se nowadays has to be
> considered only as a virtual companion. Rafael will correct me, if I'm wrong.

I believe you are correct. acpi_device-s really are firmware nodes which are
also a device for mostly historical reasons, but acpi_device-s should not
be used as parent-devices since they are really firmware nodes only.

Regards,

Hans

