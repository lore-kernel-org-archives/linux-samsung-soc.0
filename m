Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795961276;
	b=UnJ9K0JV2lfE/3y0Ujao968a2dJ6aAiQVVXO3X22usPR6m9e7HLrkqqKB/VroZIHDG8d
	 PwpXBFfJ3JAQMHtqmmfDuIV47Hbll3hAfTZBPp5e/aLk6IMoXxl9zSVuRAMVh1bx2y0mx
	 /vLQyKtNbJh7bMe/+i3GmGqTDpcsKjXl64OldW8EKrxYIk2srX0DqHygxzNficNV37sTI
	 /IRiFSxMd8pED2kBsfEDOTug9quXuD6fSqFIRM0oQ3TromSjN1xG9AyQEdi/OITVCaAFx
	 ddGc78Qp6N4ISjoVmkGFbM4dqjx1t5OC0VCkYk5BBbi2ZZZLWasg2OEUtw1Qda4UjiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795961276;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FO2i6hYLQ3OvWzT6dO7P4Xw2wZBfNgGLU6NYgYe67Tk=;
	b=qhhrmB01Zit4RtE9PssOZoUKDwKP41SagVRh1yai+AekNtK0axc+gxz19M8N2FYiqKQf
	 KewxrV4oXox6R6K2/DfaBeKK77IB7n9a/6ReuLDMwqQ96F8Cz2hgHTN7TZ+lHHgQv3q1w
	 VOK0Nfg8cu0b+rdvxdfrxA/1IivN4C9CIz2LaVwByb02cR0mF37QCY0fEA+6jAQc6OEox
	 mUvTmUcXIvG/2qldQTIxqQeUbzAni9BKeSidt99+XxnOxX4O82Xji1jOov68H08gVIPf3
	 vNpjn0nRAu9wY/C39bWm8nQAbTEl3w1b+V9DoBvwiWNRbWXrlkhswxzKKzbQqOshHXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y4Fk65oT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="IwCnl47/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C96E606A323
	for <linux-samsung-soc@vger.kernel.org>; Sun, 29 Nov 2026 14:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C96E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y4Fk65oT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IwCnl47/
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATAMAED126131
	for <linux-samsung-soc@vger.kernel.org>; Sun, 29 Nov 2026 14:07:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FO2i6hYLQ3OvWzT6dO7P4Xw2wZBfNgGLU6NYgYe67Tk=; b=Y4Fk65oTel8vZYTu
	wLMNkB6B269QXmoIytJglx9NFQWsG055z8eLdWieItXQBycmyPB4ST/80WMPOSGO
	3w/1QY+e7teVumWfGl3PTInRJ8QXtDeId3XdNu/NFGC6XNYDOe8hpDmYxAOmqpqy
	hviYco3PAJlKpvEfyV3v7ye9uqzErtL+ILIH6fTY5jDN9V3sJIHQp/3l37/JJMBF
	EH/dHWScaBH5S6gVh6vVFWHtvNwIIgDsQj/e8PW2nvFcj51JDViZU8rVZuC3gcx2
	vacs0sy6rdZkYhxqNAlTu2SGccM3KndW45cQ4PXqXjXSyuJ3ao1cnn4t1dBjhO/s
	W6rxhg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7ny6b686-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-samsung-soc@vger.kernel.org>; Sun, 29 Nov 2026 14:07:53 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so6313823a91.3
        for <linux-samsung-soc@vger.kernel.org>; Sun, 29 Nov 2026 06:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795961273; x=1796566073; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FO2i6hYLQ3OvWzT6dO7P4Xw2wZBfNgGLU6NYgYe67Tk=;
        b=IwCnl47/nklUxkjrEW7XnwzGS+sYIXEztGQ2twVorNx1tamPb3YBXp+V2O2Esy02tv
         CcgboIAHNH7/xh18mYn2+hVE8u/BMrb974RSCQTiGzICvEmr/awE6D90+40Cae9WecQO
         6f9+256z8PbL4ncz8KI+nmktKFTxd7/SpBIP6eNDRYR7LC7cCg88r4QtkxF1IuWAETAK
         VKmcrQ4y7D13wPin0XUIS+fLykDJeWZtW1w2jcOgVvcmSuHWdgU8K+aj7DtX3WIxllhW
         SMCujcAh3ZJTjtyq+Ajh9EAung5LMIkdCkwWrnzfar6+iGLOJUPXPkCqMb6kP28+FmRg
         sLnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795961273; x=1796566073;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FO2i6hYLQ3OvWzT6dO7P4Xw2wZBfNgGLU6NYgYe67Tk=;
        b=Bn+d+8XgVTWVV24i1I7wBo4YtFOpTFtWRDWuD9QwIVPiUPV+ia7YJEQwZG4IOfYNm9
         MdZ7isqDop0CdS1TeKrBlVT+YEdtssaREfWO600PrWrFbrrjeDaCNUqkJG8syh/TU+9g
         39isLZWwB+ulvapznoyubdV7CcMdpmtMCznb8T2JC+Dcu72UV5eAZje9Dg/HXhjzKSLn
         JkVnjL7Uf90HUIZLDgVc3RtvuKSW5f0CdzT9CKdWQIkoEIU3z/yifx2dsgACyE9VDteZ
         5P+334cGZgPHU04hO4x1GHbnr4WUpdeT7nE1AsnR2UAd7TAz0jYGWux9VKO3bTrumd8a
         G8NQ==
X-Forwarded-Encrypted: i=1; AL+hErG0W5xro7arhoHsrBUDG6QxzXGXH+NP3WQkhcbgyYhvsQm2zievc7g9Ql5cbam6IartL55+wnZ+4gqoRV4QeTZMuQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/5cz8cjRBQyenmDxNB7Oiy3gWRcJhbcpCrvigZQNZ+eRLavcCW
	oDlxTvucsu/pLut30SJJsvb3B6Uo0w/N8iRZnoxGLfVZvrNRUkEelFMbFUnq1EYZ2evTPcrqITA
	Coi9zbMsmFxEiYeJ0B6lSZznDGQM0BJk099+j1ko0yvM2WSiSTdFCVtzjTrqAbI7qICGS1urFcg
	==
X-Gm-Gg: AZFdTZexvqV8JzXQFbQ/jpat711IQj5W0Kt3NTb5TZk/RUmVneqBj4plPqA7qUMW/wt
	CzJPNhIsvl1sSyufrZSC2iu7OLlLhsnPqYNcq70Gp0xdYmppS5ZY6MyGWCdIajLG5bDDG9HBJrw
	7pKEj6UuPri0i9idagZKlAmqmLKqhDN7Qz4GMz7iMhesL4UJKXB1FnSFg3IpVJ7Tb6Nc6v6aDj3
	TtDPLLKPhKJeREAX4VmtnXeJtdVyQnM6WXH/YZLLJQk59/7ZnUAnqnuBPmn5GF7wxVGYJGfS7BZ
	ipoxZLEPs0haDaXRUPPyiignmuuRYNaPX1clAXuFXkt1ZZMrBhz+/TDf4QsO1Kcg3GrKVyPWnAD
	vULorGl+fFuNFjnGovMZ49YtayxOb1le/nWNYmIu0q3X4BjDjS7S5Tqpq7VvN2uiwKIi8sYXnoZ
	SGrOvyE1xXqXapjaDeJU+J+hSsINF2jEJHxEfPl7c+xipCWw==
X-Received: by 2002:a17:90b:224e:b0:3b4:22d:e066 with SMTP id 98e67ed59e1d1-3b41c7d6061mr29332206a91.5.1795961272824;
        Sun, 29 Nov 2026 06:07:52 -0800 (PST)
X-Received: by 2002:a17:90b:224e:b0:3b4:22d:e066 with SMTP id 98e67ed59e1d1-3b41c7d6061mr29332182a91.5.1795961272376;
        Sun, 29 Nov 2026 06:07:52 -0800 (PST)
Received: from [10.133.33.211] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41abb1b66sm49369964a91.1.2026.11.29.06.07.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 06:07:51 -0800 (PST)
Message-ID: <d0333474-4804-437d-a2ed-931c084f5a9a@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 22:07:46 +0800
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
Subject: Re: [PATCH 1/2] cpufreq: s5pv210: Add teardown and unwind probe
 failures
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>, rafael@kernel.org,
        viresh.kumar@linaro.org, krzk@kernel.org, peter.griffin@linaro.org,
        t.figa@samsung.com, kgene.kim@samsung.com
Cc: alim.akhtar@samsung.com, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-samsung-soc@vger.kernel.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261127113322.390337-1-202300460064@mail.sdu.edu.cn>
 <20261127113322.390337-2-202300460064@mail.sdu.edu.cn>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261127113322.390337-2-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA1NiBTYWx0ZWRfXzuxkSsS+U2UC
 IzK6ioMC/J7G10HTIJI5x+/4jp3WSu3QfebQbXUeyU0hC8J7XrBpJxavZl+/rvDrItqjrF5Szly
 A/0hKW24vgDiWagZ7oLJmcFfuhDRyAs=
X-Proofpoint-ORIG-GUID: VU81Te54kamCM9FNwRXHrBL1mtJTUVN0
X-Authority-Analysis: v=2.4 cv=TMfQ2Fla c=1 sm=1 tr=0 ts=6b0c31ba cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=SfQPy7HAtBPqrh3d2YIA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA1NiBTYWx0ZWRfX08TZjE4mJ61C
 3zRSLAscoo7i/XouNsTt18jMu+XJdwUXi6Q1+yImRg5/GLYiFo5XRt1Jr2H4oWsxMabRvLzORD6
 5eyK/3LkQ5U4vfsxvFbvnHxYbFB/PXC9Ws3dyEazOdIMmAgQJLa71xURoqGPcUOZ5Gy9RNaWlv9
 D7bAuZ+YOiiZ7mdX4Th2UR7bE4E40Oy2/MXJ7oviLzj3q74LPrITMid63LJnWVdj/SShkI5nSxF
 tRM/181kvmitS/38jutSiR25vGRTqFgDpLq1JiZmYlMmSd9IG81SlmPMrP3S01OLwNwCnCZ7OVW
 ZMPNuiAuXaCtrnq4cNkfspIRfuCJRaGXTVmH1aVnS8rfDTcaurcf/bxLM9Lnbrc5rEKADh0dh+5
 90dkeql5BaESNUQIuKBAdTxq/Usv0xTjcRb0y23aZjAXpmdSJq/2Gc4lfZ0kXjUlRgiAOsssw9S
 1Z/Knm74qEl6ab4M0wA==
X-Proofpoint-GUID: VU81Te54kamCM9FNwRXHrBL1mtJTUVN0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611290056

On 11/27/2026 7:33 PM, Tian Xuechen wrote:
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> 
> Platform unbind leaves the cpufreq driver and reboot notifier registered
> and retains the clocks, regulators and register mappings. A failed
> registration also bypasses probe cleanup.
> 
> Register the reboot notifier after the cpufreq driver and unwind both in
> reverse order. Drop the policy clocks on policy exit and release the
> register mappings and regulators on failure and removal.
> 
> This issue was found by our static analysis tool under development.

The probe error path part of this patch is already fixed by commit
5850b6ad8f16 ("cpufreq: s5pv210: Fix resource leaks on probe error
paths") in tree (git://git.kernel.org/pub/scm/linux/kernel/git/vireshk
pm.git cpufreq/arm/linux-next). Could you please rebase onto that branch
and keep only the remaining changes in v2?

> 
> Fixes: 6d4ed0f46af6 ("cpufreq: s5pv210: Make the driver multiplatform aware")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---
>   drivers/cpufreq/s5pv210-cpufreq.c | 52 ++++++++++++++++++++++++-------
>   1 file changed, 40 insertions(+), 12 deletions(-)
> 
> diff --git a/drivers/cpufreq/s5pv210-cpufreq.c b/drivers/cpufreq/s5pv210-cpufreq.c
> index e64e84e1ee79..b01b77564ff8 100644
> --- a/drivers/cpufreq/s5pv210-cpufreq.c
> +++ b/drivers/cpufreq/s5pv210-cpufreq.c
> @@ -553,6 +553,13 @@ static int s5pv210_cpu_init(struct cpufreq_policy *policy)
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
> @@ -588,6 +596,17 @@ static struct notifier_block s5pv210_cpufreq_reboot_notifier = {
>   	.notifier_call = s5pv210_cpufreq_reboot_notifier_event,
>   };
>   
> +static void s5pv210_unmap_registers(void)
> +{
> +	unsigned int id;
> +
> +	for (id = 0; id < ARRAY_SIZE(dmc_base); ++id) {
> +		iounmap(dmc_base[id]);
> +		dmc_base[id] = NULL;
> +	}
> +	iounmap(clk_base);
> +}
> +
>   static int s5pv210_cpufreq_probe(struct platform_device *pdev)
>   {
>   	struct device *dev = &pdev->dev;
> @@ -633,8 +652,8 @@ static int s5pv210_cpufreq_probe(struct platform_device *pdev)
>   		id = of_alias_get_id(dmc, "dmc");
>   		if (id < 0 || id >= ARRAY_SIZE(dmc_base)) {
>   			dev_err(dev, "failed to get alias of dmc node '%pOFn'\n", dmc);
> -			result = id;
> -			goto err_clk_base;
> +			result = id < 0 ? id : -EINVAL;
> +			goto err_dmc;
>   		}
>   
>   		dmc_base[id] = of_iomap(dmc, 0);
> @@ -653,19 +672,18 @@ static int s5pv210_cpufreq_probe(struct platform_device *pdev)
>   		}
>   	}
>   
> -	register_reboot_notifier(&s5pv210_cpufreq_reboot_notifier);
> +	result = cpufreq_register_driver(&s5pv210_driver);
> +	if (result)
> +		goto err_dmc;
>   
> -	return cpufreq_register_driver(&s5pv210_driver);
> +	result = register_reboot_notifier(&s5pv210_cpufreq_reboot_notifier);
> +	if (!result)
> +		return 0;
>   
> -err_dmc:
> -	for (id = 0; id < ARRAY_SIZE(dmc_base); ++id)
> -		if (dmc_base[id]) {
> -			iounmap(dmc_base[id]);
> -			dmc_base[id] = NULL;
> -		}
> +	cpufreq_unregister_driver(&s5pv210_driver);
>   
> -err_clk_base:
> -	iounmap(clk_base);
> +err_dmc:
> +	s5pv210_unmap_registers();
>   
>   err_clock:
>   	regulator_put(int_regulator);
> @@ -676,10 +694,20 @@ static int s5pv210_cpufreq_probe(struct platform_device *pdev)
>   	return result;
>   }
>   
> +static void s5pv210_cpufreq_remove(struct platform_device *pdev)
> +{
> +	unregister_reboot_notifier(&s5pv210_cpufreq_reboot_notifier);
> +	cpufreq_unregister_driver(&s5pv210_driver);
> +	s5pv210_unmap_registers();
> +	regulator_put(int_regulator);
> +	regulator_put(arm_regulator);
> +}
> +
>   static struct platform_driver s5pv210_cpufreq_platdrv = {
>   	.driver = {
>   		.name	= "s5pv210-cpufreq",
>   	},
>   	.probe = s5pv210_cpufreq_probe,
> +	.remove = s5pv210_cpufreq_remove,
>   };
>   builtin_platform_driver(s5pv210_cpufreq_platdrv);
> 


-- 
Thx and BRs,
Zhongqiu Han
