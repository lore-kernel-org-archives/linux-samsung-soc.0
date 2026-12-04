Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796368369;
	b=YJRCcDQsMykak2K5As/h7s+M22o4kfSeu2AsNw/SIKCOz0BT67mCco/E+LXRL6bf5mHQ
	 DsBljSfTECi6pDM4gR7H06xSdgDclBI+FNDvkX6WZZx+wp+gWAA+O+iH6jr7HKZN4ofYf
	 zP5kw0VuvV6sIq7hcjuklUL8j203+l8afpQ/zwdfijHbpt/eg/h0uhRo9s2sPmYHWENSw
	 Y4O66QUeZ+9mwplWs5stKkO6uudwBgbEET5M+v18lIeCl+zSKLjpxYhoOrw4LKDYtgnQc
	 fz1nABx33U29n3zA4dynTmEBvu/irmVdWl/bvmuOD8y9ocAi5SKzdgsTsyiGPMQbI5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796368369;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=T+8qx2tvuXOi9sxDCVe2TlT59Ev4iZ1kmAwSeSrxG9A=;
	b=KuYH3X5SmKhGOE3EeS7peNS24tuHdlHYKefS7Fq5HcSZW6AVAzGPmczAZx2etvxUTXez
	 eBgrcwQ9/qQvcJjL0yvM/3elMlG4sNbQimxanOkxDGFEbpbKn1sLAjKdjBr7aZb2ZwTUe
	 L31FpmQeoGt+Ox0y2lSXDnqDOjaT2do8nKIa5xhrIiWh3E/z60sOi+5IbazFha+GrCI9x
	 P+NDdLDqxCTpq6gD0hFZtbK7pRmfL8XrmylBu+4mtQxjJBuoi9OruS7wr3UTznSzavik4
	 dvggTVQd/FyjCemKz63Djc2XDNwGdn5RA8UJHhuCRZ2tgUDJUX4wQ/9xqhLo0JTwgAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fhgRmi8A;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U1vqfDCj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19235606A32D
	for <linux-samsung-soc@vger.kernel.org>; Fri,  4 Dec 2026 07:12:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19235606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fhgRmi8A;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U1vqfDCj
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GZTe233131
	for <linux-samsung-soc@vger.kernel.org>; Fri, 4 Dec 2026 07:12:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T+8qx2tvuXOi9sxDCVe2TlT59Ev4iZ1kmAwSeSrxG9A=; b=fhgRmi8AoEUSs5vi
	ypoEyRkBDcQA19qzXSznZ3LHOXSp918DiukdUKUQ0uaWNBki1pPUJjX1HfYygasi
	8qe/muXndnuMEerOzX1V0MR4mHnxKTb5LT/zUuANDN+BwYILDbM/Dux6aXTUoA9j
	LQIAL5hj7tQ1PHeDL69y9rCl3iftxyZtUTbJIUdo+JS526H1TGXsdiwvmBh5TGNH
	mUrSueBoKwEZvWVi//enwFCayr+OSkxLXFh/5hbIHLQOapz+53sijZTH7sWU15C/
	HGQ9ew2gDUHXH+wIJxQiRnuqrfDUTHRyX34Ncy6f6JMtuFhreo/p8FXdQ+iQ7VA3
	e2/UDA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7r0ajm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-samsung-soc@vger.kernel.org>; Fri, 04 Dec 2026 07:12:48 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b7cc3f8a4aso447099b3a.3
        for <linux-samsung-soc@vger.kernel.org>; Thu, 03 Dec 2026 23:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796368367; x=1796973167; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T+8qx2tvuXOi9sxDCVe2TlT59Ev4iZ1kmAwSeSrxG9A=;
        b=U1vqfDCjyiw51Lurz7R53uq2hTyLi7CsidF7FHWEIc3TO5NVTdwzZKN+wTfRj/4Jzh
         4y1fhDmcYytp4Gni2TEIxxuHYUzaqrUmgyN/rhuoIqCf9t4F4GfiZuJcYSMsNHG4VZmX
         s+4N6+BzVolhraKFiwOjcSwIS6+9Lw5OoDtYwuRwVNT1Gq0grnhw50OxU6wiCYxf87m0
         feF0jRlnujdqbb8JvBygXaMbdkLMOmu6fDKKulXvWZ4JT9iuGJ3GVEirK4UXj39f/0uf
         dMk050AZB7wsi6UWoFQ724q6VKa76OIEDf9VqUjoyPrfBAi4glJuHPPJLNEhjHr6IADS
         WBUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796368367; x=1796973167;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T+8qx2tvuXOi9sxDCVe2TlT59Ev4iZ1kmAwSeSrxG9A=;
        b=tImZMA3FY9kfR8YS7NrfNIBbuJ5hYiTOPhk3EEBp+yqvMU3ZiAHIcqJtUL2ioqzCDA
         f6yprAl5cS7f8silJYdG2rtrY0lDkUTxTT47+vUV1Jc2YMjFyB7YspeSFESSLbyqq29W
         UyYaseAW1wm3G59fbKo0GgUZ1hGN14qCgKUVXRZmr8dCOIQBkLl/qQM09EMG2bu2oq0S
         kLLq5yOnW8M66wd9Ik1Ubx8i/Ap1M5mfHEtgMUy3KPVVsQLm4Tc+h22DyrvReuHx7yyx
         0SIGpG7LV3X5DVikoVdUUBzVlW9iQ++bcVFoWNhyjUqqNw1QdWd1XF1dyVBr+TixZ/wQ
         1QFw==
X-Forwarded-Encrypted: i=1; AL+hErF7+86pS1l79lCtOguKOcG3OA0Uxub5WEaEzzXRyL58Ru8S02p4fOpz7988MGF+zKWlg7Ba0Zn2MYcEjkf60j7ivg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9HBD9sp9CVKJNNVRjbo8ybZ/4QimaWwAPOrxxDhvcddBmml8cD
	IkbMCjVdmXxpVvp7eRTE4xo5yHvBIgVNjPJ2SbIL940efxSc2ZdY8gHJfFAllxNA80HHBpX76Zm
	tvV6PGcYN0n73u4dcU5zEWoWuhMS0SisDjldLtV7Eo8hndc8203/2/dXFLACz7wu8+if1sEnqnA
	==
X-Gm-Gg: AZFdTZfIlf47qK6n+HSbuYSvVde5Hdw+DHzioCuwzs4DiQflzyKZ7seTn/PN+UlA2yw
	b10GyYfbcop93RBGuz9+DZD6EymoSyKmao/9G8F4gYDnW+S1ZOVfUzgX2GtyNlJXerw5TKPleCU
	4h4Z3N+A8wNSbH2mwCUE1ZoijUD+emgtg8pdC3uNF8yiXccvL+5eddwTyHGnWmJvi4nMVWhElFJ
	2ajIcZrPo64PIsvCTOpW8Sbi036+WMkNWQovLhiI0IDms+NyaJFx3G1A1J2jfRpXrhwZuBHqReI
	+Bsa2n9YVUhq7ryQ1BK5hXB7SDj9o/Ih/3w1cKaSzquraAkTwSfw/aJPl6+rQsCwolxc7KIGT2d
	tVMERYY1E9p4aLBI9D/VFCbc2aX+INy+ahCXoHU+ArLsUlWo5gnV/E3b1rIQyRkOjAxAUZx98Km
	yQQ7Gk4RhkIENaGM9O4cvSoscZXPGqgCPJUoUMZEw9cUA=
X-Received: by 2002:a05:6a00:13a4:b0:899:53a9:1ddb with SMTP id d2e1a72fcca58-8de2da1060bmr1165640b3a.34.1796368367278;
        Thu, 03 Dec 2026 23:12:47 -0800 (PST)
X-Received: by 2002:a05:6a00:13a4:b0:899:53a9:1ddb with SMTP id d2e1a72fcca58-8de2da1060bmr1165614b3a.34.1796368366735;
        Thu, 03 Dec 2026 23:12:46 -0800 (PST)
Received: from [10.133.33.37] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de13397305sm911240b3a.44.2026.12.03.23.12.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 23:12:46 -0800 (PST)
Message-ID: <7558cfe3-a64a-4dd5-a88a-ae2794832b69@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 15:12:41 +0800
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
Subject: Re: [PATCH] cpufreq: s5pv210: Release clock references on policy exit
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>, viresh.kumar@linaro.org,
        rafael@kernel.org
Cc: krzk@kernel.org, peter.griffin@linaro.org, alim.akhtar@samsung.com,
        linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-samsung-soc@vger.kernel.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261203130650.836555-1-202300460064@mail.sdu.edu.cn>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261203130650.836555-1-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyOCBTYWx0ZWRfXzfWq95xfKk7e
 B3QHLjX7Z/pGDue8xAhWa9Dcpm073PKKXhPkFFenV5JymGVamo7v5r1MJQHkqgrB5SRE0hRgWov
 h/srt2pVeVgibhk2WFaI2+5RXv6yqNE=
X-Authority-Analysis: v=2.4 cv=bIaDs/+Z c=1 sm=1 tr=0 ts=6b1267f0 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Nts9fmlweFFsmVlUg9MA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: 41PlpOuUm4GeX02JOSLjI4VFWhdusI3g
X-Proofpoint-GUID: 41PlpOuUm4GeX02JOSLjI4VFWhdusI3g
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyOCBTYWx0ZWRfX81vr0BaiSqb7
 qmcOGEtqVKxsfLdRYpwaTK15fsqt/J1xIIE/AXWBKzdQBxOvMAhZ9xhhBQAmYTT/AWE61NGuxIM
 j64yYA88I7836J77GphlFA9BgQqyLOeDD5K3bk1AW6X5Nz0TfjBIFJORpzsY3h4kHMHwBioUV0n
 dr+TlIYDQGOlYFZBzCp8oGT9sKEBNDJOfYO1LUNbdzAFVKsszfCKc+C0WZc9lz15Bo4eGs+EQD8
 nkQPRW5WybEeZsCwKeWCt6bhaYyAQjTky2cPE+QTW9Wn/mMOFfQtvfz/h6sWdgQBRZhr4C36xuC
 E20sAsEzZl0Dho6ieAWGsjqRZsrGErw1mGQE4VAvi1801zP1F6Zs2eiDM047Vc5Not2zKRLlRhT
 X4mrpkEgeGCqRV39qzha7M55uBlQcabW74/BwBl87mMLzMe/lffLxX2Ic43GXbjW7UjSqjIkXP4
 solyv4gcBbH+CKaOE4g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 adultscore=0 priorityscore=1501 bulkscore=0
 impostorscore=0 malwarescore=0 clxscore=1015 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040028

On 12/3/2026 9:06 PM, Tian Xuechen wrote:
> s5pv210_cpu_init() acquires references to armclk, sclk_dmc0 and
> hclk_msys, and releases them if initialization fails. If initialization
> succeeds but cpufreq_add_dev_interface() then fails, the core tears down

Small nit: cpufreq_add_dev_interface() is only one of the failure
points. If ->init() succeeds but a later step in cpufreq_policy_online()
fails, the core calls ->exit() to undo it.

> the policy. The driver has no .exit callback, so the clock references
> are left behind.
> 
> Add a policy exit callback to release the three clock references in
> reverse order when the core tears down the initialized policy.
> 
> Fixes: 83efc7432f88 ("ARM: S5PV210: Add support CPUFREQ")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>


> ---
> This standalone patch keeps the policy clock cleanup discussed in the
> earlier S5PV210/SPEAr series:
> https://lore.kernel.org/r/20261130082751.2183908-1-202300460064@mail.sdu.edu.cn
> 
> A coding assistant helped extract the clock cleanup from the earlier
> patch and draft the commit message.
> 
> Cross-compiled the S5PV210 cpufreq object with s5pv210_defconfig,
> Clang 21.1.8 and W=1.
> 
>   drivers/cpufreq/s5pv210-cpufreq.c | 8 ++++++++
>   1 file changed, 8 insertions(+)
> 
> diff --git a/drivers/cpufreq/s5pv210-cpufreq.c b/drivers/cpufreq/s5pv210-cpufreq.c
> index 29b1c5d..9d00c36 100644
> --- a/drivers/cpufreq/s5pv210-cpufreq.c
> +++ b/drivers/cpufreq/s5pv210-cpufreq.c
> @@ -553,6 +553,13 @@ out_dmc0:
>   	return ret;
>   }
>   
> +static void s5pv210_cpu_exit(struct cpufreq_policy *policy)
> +{
> +	clk_put(dmc1_clk);
> +	clk_put(dmc0_clk);
> +	clk_put(policy->clk);
> +}
> +
>   static int s5pv210_cpufreq_reboot_notifier_event(struct notifier_block *this,
>   						 unsigned long event, void *ptr)
>   {
> @@ -579,6 +586,7 @@ static struct cpufreq_driver s5pv210_driver = {
>   	.target_index	= s5pv210_target,
>   	.get		= cpufreq_generic_get,
>   	.init		= s5pv210_cpu_init,
> +	.exit		= s5pv210_cpu_exit,
>   	.name		= "s5pv210",
>   	.suspend	= cpufreq_generic_suspend,
>   	.resume		= cpufreq_generic_suspend, /* We need to set SLEEP FREQ again */
> 
> base-commit: ad6e0770a9243e916ade0207931108e5a2d7f487


-- 
Thx and BRs,
Zhongqiu Han
