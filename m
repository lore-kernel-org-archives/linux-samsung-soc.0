Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796801684;
	b=ejlXTVpRaDky2eQKi88qqzWJS587AtSFbMUkOFTWw0r5/WJJvtXOmxn51FH5+tuEtGy2
	 Lf7FwS3n9zGzOCb1f6MNgyAodNyVp1DsfiYf3gcXrHo2rEnZSOUhU9zje07jgO3Q6rjrE
	 z5Msyg4mpyBGFCJFh0YlM9qcATZhYNhp9D1d9oPrOHn+5yNTCIaszKevJGJJWA3h5L24F
	 g+vr6Wqpp4Pn416qzV6dong05xtI6ytn+9k7qfreuYXoLoS9x3HJFylNvBzHDFduliUz3
	 OtHqkGMeQPv1m3HLXOz1qJemSPYZNc6h4Q84l9zhnvJseWD3Dapsfhdwon36HKHBmDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801684;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=eMHFusH5sDhTdVJ3LGpd+CxgXhaPie9ChUckqnzNtKU=;
	b=xKTgmAdhZBMQ6DeNKg6lHBbeTjFtnNU1B8TPVp83G2hJquMYraQXVM2whbBiWTEbKOm0
	 HSpAsw/nS7lMUnmfFbnUhn9o2PXPktpjX1MC64NdRivOWSxlqOTAjjHgq+2HgJ8uI/AZx
	 vCVXcmytTwqjtDzGZMXv+ywuAjAF96olszL6fjbrOwRIo0fLtVmbzXCWbp1eBnR1Etik/
	 /TRi6ByIZ0toBHWkV9+rpIQxtwi8lTH9Bk4uG3iGwyvwCrDeDOpQDYFt1Wejt6p1I782g
	 bupd8MMJPeHwZLEx6bUGxZk3xudQIBSfgE2nQVyj3QjNh3/swI5L3Sp7zNhmSSNeyQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b="pYlpWEB/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.47
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010047.outbound.protection.outlook.com [52.101.69.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D785E60A5BE1;
	Wed,  9 Dec 2026 07:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D785E60A5BE1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=pYlpWEB/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=luPD0xgEVJjn5hSGe5nFy/km5DkRBoPfJrEeS3qTh1KlwEU9DKlo1mDtObAn4GbdjB/PGK6iQRuBUFk5L7FVpmlVfpPnuiRtWl5dAliJJ0dYtdWaEQUBTDBn302lsi4UnSzC3ZCBrPhyQY/fwtwWPzFAjDccv0q64SiyLnmgvyVJJ13whkK39g7yH/X3Tc4VD3hf64sU1h+OG+4cAsvmCPcoDxqSHysnv2ZlXRDGBHVGKoRdAU8eM6j8sxy2ZdarcAtZN572cnp5m5NVwbwll1KJ5nfyeU2bnvKLDsU3Sr0k89Ony0N3O8/DPWt7rCLJ/h03XneJ6U97Esu+uVUdjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eMHFusH5sDhTdVJ3LGpd+CxgXhaPie9ChUckqnzNtKU=;
 b=u0n74yQcf5/Or6XLAeho1bJWg8LZD/P7Cffjz/v08Kv4FylVrWB0dWJBgsvXGWjuw8BvLp6PkghE/g4cs77bTWBWbmSBf3708v9EY1TWPnUZE3nbYdIUdfdSomSLAyt6uvmMzEJ8TkhRNxltsPQbFTZwtZl91DXvGoUlvxf43mjvQ2GeyQAw1mFdxTkwRIJ9LduRccRyY/QFx/EVDS/LO3eqRvYw+YpKcPCBEGlr3pYoMfTMYdz7eiuDxGCaZfnpoaL/JcEZtHSdHQHjfoNqgDZn+IUtDO75PEbjpB2mPAjnEm2OPEPYLn5UfT197GO/gmdMtpln6XNuIHSh9xB3Ug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eMHFusH5sDhTdVJ3LGpd+CxgXhaPie9ChUckqnzNtKU=;
 b=pYlpWEB/ScjEbLfz208SN+jLBYeX2ES8+L/rnRGBp8ulN7ctcnnXZ0J+iEStao2CtP9X/mT7cPpzLTKMOVmLw418kMYdG3u+YQ0PmFxkkERlT21ry3Ip8qjpjrU4VZxuYIxvcZ3nQBJPhw6laz/zhY13BnzyWDy2wFGJt/cBdzU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by GV1PR02MB8257.eurprd02.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 07:34:39 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 07:34:39 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Wed, 09 Dec 2026 08:33:19 +0100
Subject: [PATCH v2 16/22] ARM: dts: samsung: exynos3250-artik5-eval: align
 multiline property
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-exynos-arm-cleanup2-v2-16-7c2183eddaed@grimler.se>
References: <20261209-exynos-arm-cleanup2-v2-0-7c2183eddaed@grimler.se>
In-Reply-To: <20261209-exynos-arm-cleanup2-v2-0-7c2183eddaed@grimler.se>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: kernel@axis.com, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Henrik Grimler <henrik.grimler@axis.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=972; i=henrik@grimler.se;
 h=from:subject:message-id; bh=mx05a6F8pmuosF4BuB7qUN4Irk6SKv3zEYsoQ8RVjT4=;
 b=owEBbQGS/pANAwAKAbAHbkkLcWFrAcsmYgBrGQRr3c0cW618CHPI7afg5a/350YIaBXu9Vs6f
 lurE2ywP2qJATMEAAEKAB0WIQQsfymul4kfZBmp4s2wB25JC3FhawUCaxkEawAKCRCwB25JC3Fh
 axFKB/0ffa68kBvhhOMO9uZBO4WfKKZFiUoPpoINgNBVdCcF37yYeakXM7vgIiglc5zOV6XJpX1
 VcPerRRFPS4HHmQiBIp3Hi7/Hllkf6urlrPSBDUNFpUssVfUC2XjXY2z8uaXdYhwZQGPx75Ogr4
 5qs2YB07XhfihFlxOziuIRBaF/cPQNqtnu0Wdv+0rhXSVoAk1MdpmCVGwxpsA4MXizM14z5FSkd
 upEjmmQIiwffzxV8DmXo6fVBv/UX/cCD5IMRpXE2rR+NQtQ7yAY4nQft/46laER/ypqkRAGNb0m
 DXU92c+7r922DGUVI5lv6U1Pz3ypl/ggYxHte/5xZeQ7vmG2
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: MM0P280CA0119.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:190:9::15) To PR3PR02MB6107.eurprd02.prod.outlook.com
 (2603:10a6:102:69::13)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|GV1PR02MB8257:EE_
X-MS-PublicTrafficType: Email
client-request-id: e64b95e6-1503-467f-a4cd-82d64943fd4c
request-id: 70a225c0-6cfc-403b-c856-08df55c6e20f
X-MS-Office365-Filtering-Correlation-Id: 70a225c0-6cfc-403b-c856-08df55c6e20f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|22082099003|18002099003|10067099003|56012099006|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	vYBPBMtcaT/Kf0JJjUYwctD2cKj9Ahn7ivDd+8wfJ0WiuJo7+T+3AIhmaOGMmUai0VpByFAK3k1Uj3QCm/yASTxLPU1Ge+44wKjGVsIvngkL1plppHNWhy+5ngYHO7r1f4WdxDv0aUn+v1/D1BJcrubmQIeHAuM/WP72O8RVSSNpXOx3Zv32OJY2AH52hPZfDxE1hSOmt3IHF0D0Yp8D16HeCdpVDJYOdNMPwT/DnUjgRpTs1KlvHZOyHaC73kOVAfDv9mDqed8iNFphN5cLlLNKjG7BFmH8I0goxADfJORGsYWMTB0Li8zWcsdNtizOnK18nK94SZmRzPbPBE8abpTrcwjx4UEnCPlBGwgp/XSM3D3zpofShLNLvExwEBQ3wMoxB4TPVIJ6hvoZmtTTqEo2yOhLbglEVHZjqqHYc+RRE4wYc4/SJ5VIdRGZKzesJ83uGzi1AFgOAjiLsfd+Mc0BxtcPrrYxfllR7kkhzpLr+1ogwuX7Zpq7boXI02yQLKv3tUn0I6vVjlJgIPNI/hd4zZGZ7vmG8XQTAI6s3gHUJpC0ukVAYxIMFxyZDTR/6Vhu+RATvXUnalMarqSBR85L6cLotYnaiwgOUy2cCX6MbAcVudpty6NnpABvxUy7MEgEIVpRYD8bCKWu6OnVnqO2mJ0HI3qfeJ1wizCgGOo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(22082099003)(18002099003)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?blcvM2orSnQ4SzUzQUpXSzVleC9ONDFaS3Mrd2dtRTRPUlJhS2NZZjNVOTJi?=
 =?utf-8?B?R0R6Zll5bWl3RmV4TWYvamhYVWNHRUpTc0lWNG1GSlNqeVFmNmRxNThGTmdJ?=
 =?utf-8?B?cWZJYm9Uc1RtZ1JRc0hGNTdHWXNPVEtpS2xVYlQvdHNiOUQ4aHp3YTZNMVRk?=
 =?utf-8?B?Q3pxVnhMS2E4eGNUNnViQ2xFTnZzR1lPNzBFQ3dXQS9FMVhxdHpRbU0wWklV?=
 =?utf-8?B?dVR4S3lWQnR6Vys3QVkrNGhUMmE2dkoxUnZIbG5CYUtQYkFFL1NJZ1cvK3NL?=
 =?utf-8?B?RWlWcm40ZE9VbWM3U0dpdFpLZ2JTaFBlRERaN3pUODB2VWpJajhVYkx6VFF4?=
 =?utf-8?B?eXpHVVNhdDd1M2dXbDhodlRrN3Y0MndMTUwvZ293SnNvS0V4Y2phOC9GOS92?=
 =?utf-8?B?dVNhUDUwdU9wQzR3WFBtQXdoZjB5UkVqRWN5aUdnNlRQTVppTTBXSm94L3dp?=
 =?utf-8?B?UEoxdGYyeHBEYU8xck0xUVBiQmVuZmIvUFJwZmZwZjVsRVhQVk96N3o1SytE?=
 =?utf-8?B?a0t0Y1hYT3MvNGdHdG01MVRXcTFPYS8vM1E3bVpEYWM5aUx3c2dHZnRrZDdD?=
 =?utf-8?B?KzkyeThsalk2YkNEbkdFeWZEWFU3RE9iY3h2Rnd5TFh2anBNRGFhUGVHRTls?=
 =?utf-8?B?OVdjbythcHBMY1RPeUF1Y3Y3NGNHeVh5ek5KYUxKeGFmaFNRNmkrQWdiTzBo?=
 =?utf-8?B?aTNhbThZc3NuWUErWWlTdC9XalcrMnY0aSs3eWZuNG9DbzA1N2o3aFk0M3JU?=
 =?utf-8?B?NWxNaEY4Ti9nd3JDKzR6QTVxeVA3cmxQMDhlTFVIS2gvRGNGYzJDd3dVTWdI?=
 =?utf-8?B?ZTYxTEtMZG81emFrU1ZNaVd2Tkh1S0kzSmJtZE9MbHlzdXdlNnNlTjk3VkZT?=
 =?utf-8?B?OVFybHdWc2dWK1B1NnMwb3NROUpQUDE4SWM2TXVOdEdweW1vVVZHQlhjRjdS?=
 =?utf-8?B?ZUZ0V2plbDE1ZEVYQmdQRkNwbExicjFNQ0hOc1ByNDVGVXhmRWIzem12K0NE?=
 =?utf-8?B?enNlZUQza1NCVEo4ZWJQWkJGR0RyTWhsdGhoTE9GMHN0TzBVUU5OTjk4d1Mz?=
 =?utf-8?B?b3dxUHpLWGNrc1hiTTRSTVhLSUtISnVSS0l2aHI0Yy8zU201anZJcFlnM0VN?=
 =?utf-8?B?VjA3MHA5N2xGRXpRb0hEOG4rN0VnOGZuN2tGaGJRRXRXV1hNTjdKeUltTHcx?=
 =?utf-8?B?bkdzNUsyR1QxT1RqY01JeG9MaWFZdUF4M1Bqc1pEYUJ5S2YzaUNwaXg3SEJo?=
 =?utf-8?B?Q1NycHlwaFBhTUVZcUVVblZza0JDQUluOXplVFY3Z0t6eWlUcDBSc3lGM2ox?=
 =?utf-8?B?UXRwb1hWc2RHS25haXJKUGp4V0JEaEYxVUMwaVJ6MkpsTlJWTWJVN2Z6OVlS?=
 =?utf-8?B?VlpvL2djS3gzbDQ5L3ljb0FLZDAwMDFhdWRQMlZ5RkdKZ0xuRXZMdmdBOWgz?=
 =?utf-8?B?eFJDSy9VcXdvSGNISGhlUnNhRkd6Mll0dTBEbE1TQmpydkQvQTZOZDJublhY?=
 =?utf-8?B?N1R3VzQ1T0RXVngyVWVFVEpJcGIzWjBmMVhFWHQxVjN0aVUybGJTZ1A3NDZZ?=
 =?utf-8?B?dWRTdTA5a2dRQWRNVTBXM2lhVUt5UFlyUk9WdndIcmpteGxjeWY2WHgwdk00?=
 =?utf-8?B?STkrOFBhT0FpazE3cnYrTU1hWmQ0NlJ4RFNNa2FPamo2N24zd2lSRkNjakp5?=
 =?utf-8?B?S1hiREpzdzNzZUJRb2FyamRTai81dVRmUmNqbCsyZmp5MVNRSm5JRjhyd0xI?=
 =?utf-8?B?ZXVrRFU1WGQxYjM0eGliK1pMbVpFWGlxeXZyOWhKNEdRK1h5OExWdXBGOUZz?=
 =?utf-8?B?Qm5MeEY3bUZtNE1rWHd5ZHFjTXBwRVp2SGlGWnFNTFo2ZXFiY3Z5M0FtTTlq?=
 =?utf-8?B?dWpyR0U0ZVJRK1FMWDY3WDhWbFQ5SkdUUkdyaHZJTHJrOEhMMkQwa1VLTk5D?=
 =?utf-8?B?UUNCd1M3VWZhQWxabnRXZTA4eUhQRk5Kb25BMlNOeVpzUjZEM2RJQlFXRzFi?=
 =?utf-8?B?cFM5dG11VzFPeExvaDRiYldPb0NaOE9uY0lueUMxRlBqenFyU0FIVENHeGxr?=
 =?utf-8?B?YmNZcDdZaXYwVEFFbXNlREhrNGtmK1UrNzduZVFmT2FEYzlCSFBYS2JITVF3?=
 =?utf-8?B?b0dMRDkzWTNyUWFpakg3c3hGWC83ZXBxTm9WakNwWnkzeDRHb0MzK2VqZkls?=
 =?utf-8?B?bkFVQVFYQUJlaDJ0UGcwZFZkVHZZT05tNlpybXd1NlJIOXVJRHVQRW5yRFFn?=
 =?utf-8?B?Q2FuNVlGYk10Q2xmNnJ6VnBML2R4eHJRbmIrWWNjSHNkQ2UvQWszVVdaRGF5?=
 =?utf-8?B?NEZ1Qm5jSFlpcGlLV3NEZzl2Wm9jOW96NzR6dE1tdElYblVRTHhNdz09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 70a225c0-6cfc-403b-c856-08df55c6e20f
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:34:39.7582
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hlZn11EO9azoCcxokm2KyQfJZFi9VWc/n67aT2tU9I79F8JUOmDOqN0YstGefRQKUyeT3rht9JUtsoazGV74og==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR02MB8257

Multiline properties should be aligned to the first " or <. Fixes
warnings from dt-check-style in strict mode like:

  samsung/exynos3250-artik5-eval.dts:18: [continuation-alignment] continuation should align to column 22 (to < or ")

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250-artik5-eval.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250-artik5-eval.dts b/arch/arm/boot/dts/samsung/exynos3250-artik5-eval.dts
index 660cc7fac4db..38a3ffd3d78a 100644
--- a/arch/arm/boot/dts/samsung/exynos3250-artik5-eval.dts
+++ b/arch/arm/boot/dts/samsung/exynos3250-artik5-eval.dts
@@ -15,7 +15,7 @@
 / {
 	model = "Samsung ARTIK5 evaluation board";
 	compatible = "samsung,artik5-eval", "samsung,artik5",
-			"samsung,exynos3250", "samsung,exynos3";
+		     "samsung,exynos3250", "samsung,exynos3";
 
 	aliases {
 		mmc0 = &mshc_2;

-- 
2.43.0

