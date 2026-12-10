Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925643;
	b=R57y9E8p8cBztUUvDaq/AYBV8bzSrUnt7Xi44YpwPlv7lpSG8bhmJJK5Uu2FnBoTDQKg
	 Y7FxecFqun5DdAdz3r8djbnu82+F1CXTIEd/7PggnxjCpZM2t45FqpcSu0keyRjTlcec8
	 Mr8ILw3J48EtYv2MEjGJ0UaCTAcVaaoZL8Ca1j9m1SY/7ZbGrEnimsC6QOeD9NNtalCuw
	 FFHGZJBoBBRElS7ZjsESsMIwKm8v1ykO/QbqwDSa1QpHoqSntP7RpGTyjeRHJnFmTGKlX
	 3uk/6kVQ4BVOVLIuGc4eEazHYYNfyy0R+/DHaEYKZHCpnE1RG6CJtVT7vrTBHjmg5jw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925643;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=O4Wn6nSb4WO1Ba9qalfozN8I+OPvm06bHWlKv9V+OXI=;
	b=DGj9T43Ro8Gu/FolsP4ouNcPPujhXG9xMeRjVlA1DYW+hOneACpqOJLhzMZ710X1745j
	 H4eRlEacpd0ASdcaQgSEXjc8mr/VBf7B7v0VgNbyCbl/brGmVGMwVzOcqxmBMKLHOLs2n
	 1eGmx7e3rxlReKRs9NjOzkUisBWh5V+BAQCpnxPejmBrBfNHBKFTcEY+r4ieFlS13Zanr
	 yn7dQxsAgOCz3SbYXn8BBVJ2q+9Kqc2Njla2fKlQEDJqXuplOLOJaCRa4D/NuW6D1uy0K
	 gtMDMLRIlhjICrJAQb4sELfdBQeWg0BhklrF2uHFiBtNTdN2lcywIfoMfJ4suJSMzCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S1TzdITu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hk1oJIR2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5C65606A31D
	for <linux-samsung-soc@vger.kernel.org>; Thu, 10 Dec 2026 18:00:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5C65606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S1TzdITu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hk1oJIR2
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADU8Bh1282580
	for <linux-samsung-soc@vger.kernel.org>; Thu, 10 Dec 2026 18:00:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O4Wn6nSb4WO1Ba9qalfozN8I+OPvm06bHWlKv9V+OXI=; b=S1TzdITuUaAQbD1F
	Fh8ncKeBsZ83/J9Nw6GzHbyYi3Rui6sDDd+V6HjSBHg29aMmVdTiQDcnRtV3Rjpa
	85q532jkEzX/BbJLGQIsOlYLvptfgfunR6HOYsYIp/KDMTuTYBq0ESHbR9fMh3nV
	lJjVieF6y8XBk4VSaaFSpiFYv25+wMrG8GZZD/QvgYUKyDMqDD/1KojZ1TM5uy6T
	emYIw+QBq1Je2c3bxGTlnxUBOEPJ5F9+/YtD2Vn7cC8T0njiDsmxwR8FEHAIAv/x
	pvYWiDRzF4CU2MTDKK4m9RBbQT6Dhcv9UzVBs5eM8JwIH5q8klSrkpYV7cHMhl7N
	HhjBBg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw169gja-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-samsung-soc@vger.kernel.org>; Thu, 10 Dec 2026 18:00:41 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b45655b428so57659a91.0
        for <linux-samsung-soc@vger.kernel.org>; Thu, 10 Dec 2026 10:00:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925641; cv=none;
        d=google.com; s=arc-20260327;
        b=V/6iA9jYpbbURx3nnNucpL4ub41TBXUYT5kH4ygDJo+SDa4DYzn4wefNrV8W643qIs
         R+NDvbrX4vxesebmHzhIK9I3lYZ662ywbUdO+cV5vbcDhRn/Y7nVlcurYMwaFBYZ/PGB
         k+SP7miASgG4FjANH4F22PNjlzxd48VTEAjqZf3wB9iY/NaBDo5CrdQUTJI3jM8m0ef/
         rMjD1Zp/VF4StCZ18EfMeZR4NQ/LbVw6F/kvlVHWBBxsYyMRQN/sPlCNRsA5r/YWXNXB
         OLluldvtGyu7YKLCms3ek+x/+GDXQZJ5Q/QTqOu0yNbnXnxEDpRi/cKJiiMskJrPnM2N
         GjCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=O4Wn6nSb4WO1Ba9qalfozN8I+OPvm06bHWlKv9V+OXI=;
        fh=LsmVDEdCNQV/Cc+S7PC0ogEvIaVXZZI+dKb1TaBIIgQ=;
        b=RBc8Qm7WpaVCNbdDOVVs94qgN89OgZi0PKfx3rDKmIbjjkDNwxyJa+BXF9CNurCbdC
         sFipSwhxUVloJDGsqM43mmPehYp2o9haFJbVf0x6aYeKa22uWJP+ZeLcpdWV+scI2Iyc
         o6JurS7Yq4e80laNFUkS6Bzmf3AugL8nfV/hdepieWd4OFWCqLhk541ZoqRJJVDMWCQW
         iwzZx6P9XWE7Pgr4U+oCzjDAhoSxp2Rbe4dpNn9aInh1Gn/JQtJwdn1+1Djx6sx4lflL
         4YN84guh4acyFrhWnkWW5mni3b9KT2e3tfJYrdQZ2MeB+6NlXiQlnau/XEpb6kD7CRnG
         7+BA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925641; x=1797530441; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O4Wn6nSb4WO1Ba9qalfozN8I+OPvm06bHWlKv9V+OXI=;
        b=Hk1oJIR2SjpKnzS7YV/0sMlUcid3NIgfPvge9gJSMAnXMKmfFS9lnoN4j7EXyo7swy
         PjlmX/uzLpdNdr4gwCnPF1lLMFPL0eZk8R1jDR1fvVr6k020NLl8VkaKma8ta0X7mzES
         8asjQ3Bha/TjDrppQdVC44Auw/kqMPyfnxrjC8MM5IOGnGil4Thfh/VQhobS4NuhOho4
         30xwd6MrM+8csTzlnidwQjdGXuLjij3CcH3W8P811ppDt1v8/Ik/jo6XhDH+VH3P29VQ
         bGLWMBi4rbIUsqJVm3U4ylmFv1uHc+PalO9vHq/oLjSl9op3MRpBZ/RRJ39J+9mpEwj1
         YxBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925641; x=1797530441;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O4Wn6nSb4WO1Ba9qalfozN8I+OPvm06bHWlKv9V+OXI=;
        b=XivkB3sjWeAJZ+Q9eHiUv5zA+q59DwUBhDsS27pfllZh6kK9Q8hDI9tfBaThDnVhFi
         efxFgq89Sf4ptOn58YUbZmiaBA815scStjFjOoJEr6X2zk2D3jhwThktgH363v6zDXIc
         1F9D8OoDGAqayTt4DQ5+jRG+5o2RSwpXI+/gnM/+kNePX0u5HvWj+T/An8+ZdO41qEs8
         u9/DtJd4Xl/yoCrjV8mTArj4pX40EHOEDwcwGxzk1bZYvGvXrVLFaFPBzMceqagyisIe
         E/Y6XAVcsiZTgXZkZLyUFizH9WAulIiAIqZR3ujDtsdzKldh4BepDWDKn0gCTLJ844FY
         5fGw==
X-Forwarded-Encrypted: i=1; AL+hErEqi24DNCalEsB/gB8GTSzL0rouPVrlv43/BtNBvI4+Z7tWaIHFe9P0r8jjJZUCgaMdqXMdw22WH+WfqgM3UkiQcw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGV36uFzxAA15QgR1JDqQfNp0Gf0jeRd9Srua3gffYzUSCA7cnp
	B+Jn6cUy+sBv9Iy4nvRdOYXHbB+2ACLePJLaQz+AnPZ2O9F2hu8RlU64yPgWg5uBTwvrHdigb3r
	Tn7kGu1rHt62h8KIQ9Sq/+9yAw9A7bqN+KBoqWfJbW854l2+IUBnUTptNSR+E/8RTEmY19O+SaG
	PPGx1l3YuHrKF0TLoDWqHFq+A967UIE6lVq/n4ErDg4Dl0wN5a
X-Gm-Gg: AZFdTZfssXkTtyc4Dntox1OpJZJr1yX2eSmm3FFkM9saZxdNMxCQKit1MjJfMVvAQqZ
	mKxVk3AP4ABWd0PL0CcoqERotPoQlZbMlnizIdOsz1fyk4/T2+rDa3mb45NjGhv9Nsq8TABM69d
	06IbgAVuyi9+jy5LHN18MZHzcu8WS9zBHRs8Wy2+6/D5V9UDoMV1yfDlIZSA==
X-Received: by 2002:a17:90a:da90:b0:3b7:e55b:c4e3 with SMTP id 98e67ed59e1d1-3b86f35a70bmr7257637a91.16.1796925640919;
        Thu, 10 Dec 2026 10:00:40 -0800 (PST)
X-Received: by 2002:a17:90a:da90:b0:3b7:e55b:c4e3 with SMTP id
 98e67ed59e1d1-3b86f35a70bmr7257595a91.16.1796925640167; Thu, 10 Dec 2026
 10:00:40 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201140214.3318398-1-202300460064@mail.sdu.edu.cn>
In-Reply-To: <20261201140214.3318398-1-202300460064@mail.sdu.edu.cn>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:27 +0100
X-Gm-Features: Aa3M54qxQ-5aeyZey417UlILIZL4atFW1Po0hs451gkPotAiA2UuqPb2RZ1fUx4
Message-ID: <CAPx+jO8GBsa_yC7L+LPyuNEz8c1UOHGcN_yVJmiRUEnHCqRR0A@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: samsung: Fix potential stale domain on probe failure
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: ulfh@kernel.org, krzk@kernel.org, peter.griffin@linaro.org,
        alim.akhtar@samsung.com, m.szyprowski@samsung.com,
        linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX6Y9YmrG69mB9
 nHJSYv6vSwB1knsdO8xVaCd5fG+JYgyGtKJA3oolcqXBcuYusrJJIziIC5ZJM3ty6qwuHPm/ytt
 z518G2uJ0W6bxNpBVnk+hydTwZYyyEA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfXwvyOYrcZc/TB
 ZipZ2SvoD2RTwctXHbDoJ9YPSRnlpEmuN/tUHDREvLlF+vANSCNSmApjYJx/1+FeNxjtMSS0LDd
 fHSAvTHbmVu1js83EixNwhYPXQ5RMYaxG4pVlZK5vClSsz5LrjbnKRgjIRcHav3jxE6zcISl/Vd
 IMzivCHSD/28/i3/RVLh+dFUlq+N50rJzjXa4ys62S7WTYRbte9IEgHRW3mONh2SFE2tghupPS0
 /V9t/oM/5UnG6i4YXe2OT1maLnpxvBKD+OoA09ViNGCxhz4zzLGxY1/3LIYY80JAupAYLBAXiTH
 eKe5YFzjQlG6yvI5hc04NyeLTdy/Ku5K/8kldNkK9zLGRqnMBFj+St4uW4dnE+HiyQI7isUykGc
 J4qxrpJEnxU+hv25l/kLjEY0X6kfuaLczIlzJGaC3dm0OLGEsIWsmC5g8ChCJ8wJhTecwwApOOY
 UCWNoDdxxcRHUPeWV5Q==
X-Authority-Analysis: v=2.4 cv=bNqDs/+Z c=1 sm=1 tr=0 ts=6b1ae8c9 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=j73C86TpoC0WkAwGfVoA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: GC8a1e-v5KEwoTFvfgkomTN4IDowcuKH
X-Proofpoint-ORIG-GUID: GC8a1e-v5KEwoTFvfgkomTN4IDowcuKH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 malwarescore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 bulkscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071

On Tue, Dec 1, 2026 at 3:02=E2=80=AFPM Tian Xuechen
<202300460064@mail.sdu.edu.cn> wrote:
>
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
>
> A provider-registration failure releases the managed domain while
> leaving it on the generic power-domain list. Subsequent list traversal
> can access freed memory.
>
> Remove the domain on that error path and unmap its registers. Also
> handle domain initialization failure before attempting to publish the
> provider.
>
> Fixes: c09a3e6c97f0 ("soc: samsung: pm_domains: Convert to regular platfo=
rm driver")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Applied for fixes, thanks!

Kind regards
Uffe


> ---
>  drivers/pmdomain/samsung/exynos-pm-domains.c | 17 ++++++++++++++---
>  1 file changed, 14 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdom=
ain/samsung/exynos-pm-domains.c
> index c8c2ea06e990..07294a12107c 100644
> --- a/drivers/pmdomain/samsung/exynos-pm-domains.c
> +++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
> @@ -139,11 +139,18 @@ static int exynos_pd_probe(struct platform_device *=
pdev)
>
>         on =3D readl_relaxed(pd->base + 0x4) & pd->local_pwr_cfg;
>
> -       pm_genpd_init(&pd->pd, NULL, !on);
> +       ret =3D pm_genpd_init(&pd->pd, NULL, !on);
> +       if (ret)
> +               goto unmap;
> +
>         ret =3D of_genpd_add_provider_simple(np, &pd->pd);
> +       if (ret) {
> +               pm_genpd_remove(&pd->pd);
> +               goto unmap;
> +       }
>
> -       if (ret =3D=3D 0 && of_parse_phandle_with_args(np, "power-domains=
",
> -                                     "#power-domain-cells", 0, &parent) =
=3D=3D 0) {
> +       if (of_parse_phandle_with_args(np, "power-domains",
> +                                      "#power-domain-cells", 0, &parent)=
 =3D=3D 0) {
>                 child.np =3D np;
>                 child.args_count =3D 0;
>
> @@ -156,6 +163,10 @@ static int exynos_pd_probe(struct platform_device *p=
dev)
>         }
>
>         pm_runtime_enable(dev);
> +       return 0;
> +
> +unmap:
> +       iounmap(pd->base);
>         return ret;
>  }
>
>
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
