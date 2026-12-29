Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798558523;
	b=O4a2n3fqmXiT34lOUYm32HqRqs0dDsyoLh8AbsZKsGBLAC5MiB7/4FF2utbDY6cTj8W8
	 PxO9bJyDWmD1lrhrW48Wkw/BSUafwkfVTRgvhG87XEhGzaR3e8j5TXLm5MpFKsCkbh6Up
	 pw7hjFtXnJIOljTjVwGX5MyZqKoGlN32BNcO+8AsZORZRtuzM2JofCIDTYsy/sDH0LNHH
	 qhDluSSt8vxuwCYOkW2Ouo0fNSD1j+a2gzBXWijoAMNxrLDrNG4tD9arGCNkGHFQvlcXe
	 lhAw8YOJehegS572onMncyRi2yhc6rBrtTE6fi5kxoTScflEdYrRT8m9paMuU5xKAyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558523;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=;
	b=E8+zEsSO48jxiad+mJ/Dx4t2eY1sgDQRz4sAMYyvtwIPDpJocXT1tmSXgLPY61xt6sFe
	 /r/OHEINcY8zL/w5JoORZpXxwpcfYS90d6wkFvmlEoxZmL6hXgzqJlUc8aLicS5txhyLR
	 v0N3xfz6IEtmBrmj2bMDe4I2xacsJaAAkMpRD3EUP8mYlEJgZpkLhbtWXTlN2VvRwV/Yn
	 ScpaSXn7XWEYiaDosy8KLXpKwMvurUBTEs9pF0AejmB9OmOtfiSVobqBi2+Y0jsq+3ig6
	 y8bq1tSKC6xu9whd53tMgkhsrz8Tj3DTe8Vt1MaYJa8AxAvaldMReX+7epOn//X0sTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NDEtWHr3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aNdRlXcd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C31F606A685
	for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 15:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C31F606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NDEtWHr3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aNdRlXcd
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTFUxsP1472237
	for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 15:35:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=; b=NDEtWHr3ZwdZ6cTa
	8n+aq7IfDb8NTb1KPYUQaNXRe3ICyuxLtp44WJi4jGf0KhdhKIzWmlDg+pew5Kmo
	g2/mTb3Fwu4u+I6YwP2QmGXdHukvkGuolz8xa3KusoOkHTqL/WP1gcD6X+zc+3JW
	n0zLPq2iE304T58VvICSgadEvbsf7IWvqd/YA1ChtVQDcCXCPp0HsfaNCJo/Ay8V
	DhhqJc5TYZdJKqL6/l7LIBvPVcawqfxx5fxZiQ/FQisLM9yVN6WMIWfdhQ2MQGsw
	5Fe1XHifxvNK0MTeU0YwUh46smiqzI8+Pa+obQs/7r7QEreIKoh0AnLTRRFTgw5k
	nKBBkg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juw58k9sy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 15:35:22 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f76729f505so64030295ad.2
        for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 07:35:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798558521; cv=none;
        d=google.com; s=arc-20260327;
        b=UwEMKXJf1wrEMQU5CXo4543aWZV6NfVa+6gynT/gZ9j7DvqRAHVHKUf9/dtDTQVceu
         ItQmjkfBDDju7wL87XBYxBixF2Uqpqh6/i1G1i4IVLovMpyszJxNH+b0l8G3pDXqCCw6
         6WufH39ZjjHT/po3l3A9xfrNujS6PA8fhLFurXyN7QeVE5cnCycTLiW7o3YfOBSEVFVe
         rckYLmuhFliNCPAwzSYW7eWZRoukaVQCSwCFjlSR/dvCFYL7JUpczwnbJX+kSbONQ3dB
         VokTVCeoPUrcGz5R+Tr7CyJi21sTdBo+APcd1cATemO4U+SekOB/cURJ3hCEtdkdbcDf
         8maA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=;
        fh=96DC/DIS4hdJIy1mnrrE4OGI2Mmz+63gOJfID4qBMS4=;
        b=H0yrQI14uP/YKe/9NxEz8Hr7JD8srLn4Qzmxm3o0yNXc+Wui4OpI4/t3FOuAgMwJDS
         Hgjettk/wvNDreZsE21vE08BZsgI4tMrGUTuUc4RvVcWfzANTKEwDL4Eix2kCCUQyZZ0
         tHHAYYhXOsAuu++chkVKLjinEr6juBQFCjJEpv4/3NXqv7W8V66q9G6SyFWqLXA/IVc+
         qlKWdFkvIMwE8jXYOOp7luGnqH5vzLQMGrb9MzhRl0u6JI9bZZ4JxX0qpPf2pykV1DZn
         +MWgqO+wzvb7NQpeKNTgBReA62TKi+qGVKlras6CdVgv56+Sf0xYbOIwfJV5uX1pwooa
         OKrA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798558521; x=1799163321; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=;
        b=aNdRlXcdSmPhL+R31n2gFOdIXVp0MOAaj9+uWSU5zoybuADIYW1/WydoFyFC5W1909
         ZuFw4B6fZ4S0hDvAPX4Pf+4ct7cRqmzxTdkkINTmoYBI9QnPggdIbFISZPBxxTo1D9Qv
         lPJYXPwPsmblgovlikSn/OCBGeJ0+l04tBXw5nzahHEyu2EJJwTiZzu5d6MXBJlp64ji
         jDsCe8sz2ks045sEuJjvSTBQfqov/SKDUBBE2OhwvzWky9q4GyhbY9XB0tQ2ErU8iYFe
         5kdCeSX5eSiJAD+p3FnnTQ5N0IJm4Z5+kGrT9cbZrDbal3VslOZPrEDqonN24I/oz+qv
         j+Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558521; x=1799163321;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=;
        b=hbTp3aV3PlSHvi2UK3THYBb+Iy+I7ZJHIItX4QTv1PxQ/BfnDnsrVSHSGq3LOreNrb
         mZSNC8EL1PlPjZhdjYwXufquUJlYJsBkBTyp+WfYX/CQWSnYsJBINZirQwKjK64DLe+9
         xZIxiOW8Z2spMyFDDNine9eIza9Q1/sSAM0A8XoDB1e9OWpA2W0JB6glO1Mc683Z1j4y
         IuVAB1K3b/+HmFfU8Ig6oPLewbinGXfIbHp59Wo39bGDb4jW0VoyijBgR9fiyyaFGvxY
         MHUfr7baOj7dyoV5oPURJ888Rs/ITRhGlZ4DRHaydC4Z7ffF7cCtHSZbqxga5sNUFEFn
         SLQg==
X-Forwarded-Encrypted: i=1; AL+hErF39K0SIe6GNtW+c/p8E0N3rL/SfujRDDqSEBGf6OOLrrSoE+NF98DA8Pzkze2vNCH9dhWhZju47Wc2U5FIlDvbOA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHzIt694xNPDn6z+ru/JJpY7SjVUfwTsrP4dAU+zJzOWQVjZO3N
	VfMRy/qnfWMqHMvbSOYCEjMNU0+1VKVHK+u8uzJNv+ayxLeyv2g+y6bSvDgbS7jdX3ELyFFqlbN
	2KWDlt+uTGbPc6SOeH/W1xA5dnxwIvMi4bGv2NDyOzzJQXHkEPkVGSNBNp7Ma5G4oW20AtI/EQB
	VhYz4eQXpwN99UjP7K8gJpT7iNsrlSZvuYzqh6kZJyzigmTHQ2
X-Gm-Gg: AZFdTZcP/uPCnPfBB/Yqy0MwsBU506JkJo/+zc3UJl8ZGzu9s8OhoECMoy0Dmx6GWMY
	s7EQmWIMx0p9b0rxLNVvyhL4hg/Qj1YGenVQnDyy9qe2xy3EaW/FV1CaQml1DXWtZVDkQucYsfQ
	JvSMMD2XLJ4o82i8wLyVO481lTE0yUVCsnJ8O+OMZ/EeYvelZltFJG4ZHP0GxIRTtq0Nh2
X-Received: by 2002:a17:90b:564d:b0:3bb:8e76:56c3 with SMTP id 98e67ed59e1d1-3bbbb7b6ffdmr19132123a91.43.1798558521454;
        Tue, 29 Dec 2026 07:35:21 -0800 (PST)
X-Received: by 2002:a17:90b:564d:b0:3bb:8e76:56c3 with SMTP id
 98e67ed59e1d1-3bbbb7b6ffdmr19132106a91.43.1798558520925; Tue, 29 Dec 2026
 07:35:20 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
 <20261206-clk-sync-state-v4-4-5990a685ecc6@redhat.com> <CAPx+jO_F2QmryCDdxO=yvgjgt8TdODFD+ABJBnmDT-57i0r=+Q@mail.gmail.com>
In-Reply-To: <CAPx+jO_F2QmryCDdxO=yvgjgt8TdODFD+ABJBnmDT-57i0r=+Q@mail.gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 16:35:07 +0100
X-Gm-Features: Aa3M54okDkDl-ZEX1SCyCBsQNKqPcCfh-BmU7Q5WgaDVOTNgtRlErihrtMPtliE
Message-ID: <CAPx+jO-G6qvHwVrmVpG59sUbQzPHd_94n-fG2EJCNwUXEa=HnA@mail.gmail.com>
Subject: Re: [PATCH v4 4/9] driver: core: add dev_shared_sync_state()
To: Brian Masney <bmasney@redhat.com>
Cc: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Russell King <linux@armlinux.org.uk>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        =?UTF-8?B?QXJ0dXIgxZp3aWdvxYQ=?= <a.swigon@samsung.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Maxime Ripard <mripard@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        driver-core@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: GZj7olGD156iNmhCqosZU58wdK-vdWf8
X-Proofpoint-ORIG-GUID: GZj7olGD156iNmhCqosZU58wdK-vdWf8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MSBTYWx0ZWRfX3Bmhn93oAk7m
 vGJ2cq5/wG0lAdUHG/OYy491VwbhqH6Z5qcR5okt8dq8L0gVps1n4L7ScuvPMxi+mVWhBHb7upG
 AkMwx8mBs90e5BFesRvs16D5dpkR+l40rxPWrGf0xnwFLrKH4e3QHvL4kX5AFGbPA9wyhc66Yu2
 1UbWi3aRzHwGPn3qb8Yx37DdLomCs7+Krbm/Fraf44lbBoushCjOJuJ6/Mp37QgfbmwSl9oFtnR
 hbKJM2VBka7klvOMyiK4SU/R/AXUn6O9an/HCMytkU7onyzPhaiuEo8V6JoFfvvgyKXZHrQ0TTP
 Iv1HcdVva2DNTiYrbM/8kWRlouYRgNLxUDiPegQEl5hrXnnnh394qWkFw87XRXTcKN1M2hdTCSX
 P8rDGkzzty4/D6e9OSHBJptaq9BGk5oUiJY5DR6I4VoXu0vwWuEk1YmH3n3WM6+w5NwEWp0g9fC
 iS34WLIM6I/myjXFpwg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MSBTYWx0ZWRfX5AYQK1kSM9CW
 hB9/dhmsgqvAGk0uECY2BF9VmUAamrR6IMC/h74hm91KW5FoQaxROnllz7+ZJWSuuBcMF03+Jeg
 mEX/2nPJMslhIZj3FaJhP5lXxh+CkB0=
X-Authority-Analysis: v=2.4 cv=U6YHnuru c=1 sm=1 tr=0 ts=6b33d33a cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=OGjWj8McAAAA:8 a=EUspDBNiAAAA:8 a=20KFwNOVAAAA:8
 a=OXugWyjw8jQUkc8W5_0A:9 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
 a=UYjydHh6ynBBc6_pBLvz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-29_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 suspectscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290061

On Tue, Dec 29, 2026 at 4:29=E2=80=AFPM Ulf Hansson
<ulf.hansson@oss.qualcomm.com> wrote:
>
> On Mon, Dec 7, 2026 at 2:50=E2=80=AFAM Brian Masney <bmasney@redhat.com> =
wrote:
> >
> > A single device node can be a provider for several kinds of resources a=
t
> > once (clocks, interconnects, power domains, ...), but the driver core
> > only allows a single sync_state callback per device. At the 2026 Linux
> > Plumbers Conference in Prague, the discussion settled on rather than
> > having each framework install its own (mutually exclusive) callback,
> > the clk, icc and genpd subsystems all install this one shared callback.
> > Because they install the same function pointer, there is no collision,
> > and every relevant framework gets a chance to run its sync_state
> > handling once all consumers of dev have probed.
> >
> > Link: https://lpc.events/event/20/contributions/2504/
> > Signed-off-by: Brian Masney <bmasney@redhat.com>
> > ---
> >  drivers/base/core.c    | 30 ++++++++++++++++++++++++++++++
> >  include/linux/device.h |  2 ++
> >  2 files changed, 32 insertions(+)
> >
> > diff --git a/drivers/base/core.c b/drivers/base/core.c
> > index cbe05197d4a0..3d35becbc076 100644
> > --- a/drivers/base/core.c
> > +++ b/drivers/base/core.c
> > @@ -11,12 +11,14 @@
> >  #include <linux/acpi.h>
> >  #include <linux/blkdev.h>
> >  #include <linux/cleanup.h>
> > +#include <linux/clk.h>
> >  #include <linux/cpufreq.h>
> >  #include <linux/device.h>
> >  #include <linux/dma-map-ops.h> /* for dma_default_coherent */
> >  #include <linux/err.h>
> >  #include <linux/fwnode.h>
> >  #include <linux/init.h>
> > +#include <linux/interconnect-provider.h>
> >  #include <linux/kdev_t.h>
> >  #include <linux/kstrtox.h>
> >  #include <linux/module.h>
> > @@ -25,6 +27,7 @@
> >  #include <linux/notifier.h>
> >  #include <linux/of.h>
> >  #include <linux/of_device.h>
> > +#include <linux/pm_domain.h>
> >  #include <linux/pm_runtime.h>
> >  #include <linux/sched/mm.h>
> >  #include <linux/sched/signal.h>
> > @@ -3251,6 +3254,33 @@ void device_initialize(struct device *dev)
> >  }
> >  EXPORT_SYMBOL_GPL(device_initialize);
> >
> > +/**
> > + * dev_shared_sync_state - shared sync_state callback for multi-resour=
ce devices
> > + * @dev: device whose consumers have all probed
> > + *
> > + * A single device node can be a provider for several kinds of resourc=
es at
> > + * once (clocks, interconnects, power domains, ...), but the driver co=
re only
> > + * allows a single sync_state callback per device.  Rather than have e=
ach
> > + * framework install its own (mutually exclusive) callback, the clk, i=
cc and
> > + * genpd subsystems all install this one shared callback via
> > + * dev_set_drv_sync_state().  Because they install the same function p=
ointer,
> > + * there is no collision, and every relevant framework gets a chance t=
o run its
> > + * sync_state handling once all consumers of @dev have probed.
> > + */
> > +void dev_shared_sync_state(struct device *dev)
> > +{
> > +#if IS_ENABLED(CONFIG_COMMON_CLK)
> > +       clk_sync_state(dev);
> > +#endif
> > +#if IS_ENABLED(CONFIG_INTERCONNECT)
> > +       icc_sync_state(dev);
> > +#endif
> > +#if IS_ENABLED(CONFIG_PM_GENERIC_DOMAINS)
>
> This should not be needed. We have stubs and
> CONFIG_PM_GENERIC_DOMAINS* are not tristate.
>
> > +       genpd_sync_state(dev);
> > +#endif
> > +}
> > +EXPORT_SYMBOL_GPL(dev_shared_sync_state);
> > +

Nitpick:

I am not that fond of the function name, but I have no strong opinions.

Would perhaps dev_generic_sync_state be a better description?

[...]

Kind regards
Uffe
