Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796801667;
	b=QDIvwyl9rBKKLMHYxiU62Ua0cHMN+0sqdNSIfv/vmIq40bb3RGKCcpTxoYyDP08yvyS4
	 fN1kKXDa3vTH607Fnask0lCfRF+IucdQzktWM/7V4QWQPbddU9OKIn+p87VhVN5RfD8jE
	 IxalkZvCY6Ru2dCJikwX9236SGGoGDYHdK00Z4B4Lj4iuPM2grswkNQDqO8zhwORJYt1g
	 3fSp5/FgGfHy/MdX3g8fTKtIllmQPjON87YWOo9OfNTy+T1Wi9kwG+seYS8ZmnLkTyoo9
	 b5movDcNY47HLm7VV5/Oh1NS5gTABX5jKbtWORff6ZifPjaCBYKRkSqf/zEkC5W1uCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801667;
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
	bh=q+bM4qHL2ACzJH8ffoqjRIq30QaysQFZJZdvR1wnxpQ=;
	b=2geDShFllguYnyuG9h8Ij+tFIZdLtJWkR/j/PRyw/brNw9mUDngQQS2TEeJoA2QlU2Q3
	 j6pHOPfK1TIIocJEPHYQ+1XCDQyY2GDm44JypUoDaPNIIDlgOOwcb1h325C81CZERjkQ6
	 NzpFSe9WVo1B8ZpQYCw+oWqc1caQquuHZzvE6Fh82Y3FBKwDOeorWNkmJfeXdukquj5SF
	 gw/0Yxt8VP0Qa4x9ilbbXPas/qtubdQoJFgKCHh7oRTDaBbXC1SILs1+9nioxmdBSIKm2
	 HSC+5/Kpc0bNBNI1qPhfShI9tReQlOvmQfvFLcBjb9Wq4CMpZFex+S0Rwri/YiZ12Ag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=WLUVmH0R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.68
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011068.outbound.protection.outlook.com [40.107.130.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59F21606A686;
	Wed,  9 Dec 2026 07:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59F21606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=WLUVmH0R
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t931Pzh7qJWXGf+eIpVt5+xwJMUHdjcp02Qg8PZUbRzdFWyfE8TZPl8ApKyJ51ToypRVKGIbdHAVx1a3S535Bt3zVRDpWE+IfWp5OC26y6nf3agXOcVSzCUC7XBt3mfmvI0H1iEGM5rkp7Zrz8kBfJ0RTvZeYdJBmZlajt5J/G1TUNaRbbNBNlFgn05N1o4QO6BcZAknqV2JL1YSXLZBjNMgHMEmWWR6A4VwSNWnYnRQARhePsBIxg9wA99cMxmKVTX2KzIiYlPtPkMJ9D/trRGRZquayfQwkJ9uZOvV6TVrGUuDek9byjGxJrOh+jXpe5Q8Zxs+7TVObx/Qs2B4hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q+bM4qHL2ACzJH8ffoqjRIq30QaysQFZJZdvR1wnxpQ=;
 b=RmIoE1k1Xunp3sNR09Ozdg4/5XebcXHParf/JZp7Bv5/PrAR6sFkdp5Ffk0cR5K07ZekOxmXdIRVf4G9yG0DWZgutE+urc2Rh2f9rb5i9eNotva1W3daxlnLiO8+g0eQFSPEcum3ac3sYQOjIAgJNig6dVLbwCmXmS9ZVGuNhoB0ddYPQzObmKuG3GASbnHf2rcLvP2jBcUjXcO8jZ3DO//UcS3En+lAm+5L/X0sG06OGvt7Fed29OT2vrjeFw+QsrKbWFXzfT/6HnZNutyanifDQ3ypGefPc4UR25202Y/3B1epNgfF1Wp1GunrJeunIuBWCYRMtmPoOvrGn0v+dw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=q+bM4qHL2ACzJH8ffoqjRIq30QaysQFZJZdvR1wnxpQ=;
 b=WLUVmH0R5RF/q6j8M7DErOkEgqWCFPWIlkj8mY6p+SC/fyrPXnHQewR0TBKAX9tt6YD+UEOrCsLLePNz4KbL6RJ7RyQfwUmrtXxAuLoY9y8bzYSfDsx34vaJMeubyudAHdWGVf+McNhdaiY5YEvsGUOjkowP7YSuynG6dr2TMZo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by DBBPR02MB10580.eurprd02.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 07:34:22 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 07:34:22 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Wed, 09 Dec 2026 08:33:06 +0100
Subject: [PATCH v2 03/22] ARM: dts: samsung: exynos3250: add blank lines to
 nodes
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-exynos-arm-cleanup2-v2-3-7c2183eddaed@grimler.se>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=11558; i=henrik@grimler.se;
 h=from:subject:message-id; bh=7Xztg4UQ4wN7GHhMqLd/rI3iwSfSj7ueVUyah+rUe+w=;
 b=owEBbQGS/pANAwAKAbAHbkkLcWFrAcsmYgBrGQRTDZMEB/q2P4txQX4ZadcPV+e9WCyNPd17l
 gpBsTJrlVSJATMEAAEKAB0WIQQsfymul4kfZBmp4s2wB25JC3FhawUCaxkEUwAKCRCwB25JC3Fh
 a9RPCACq1SdpLIP2DCvmnuf0csVItZxo0lKKzjw69+U6yjGts5sgdjFd1AHzICJqPynjNuJQqvz
 s6b9dQcicIaDY1G+nX1hHBOFAK0zyZfJ1Ba8WutPWKREg1W6KmcVpQYra25CeentfBLlV64iREk
 n6V4Fgc4F+a6mANlWvXDVwKwhV1d2IeS54KLDrFndfdluIFD1jSufSYcCaRPHxU2rr8Gqo3ZycL
 CrEtiHfF1hZQqTFNszJb1c3i0VkA68R/ewm1ew3UJnKnAadziTc/x8uoRWUQ5ykXcPvYmfZ9wq6
 tXZQvyc3VYb9uE2TtxjdtF8MRtbpWBVdhqnn+0LRdIfFo2H2
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: MM0P280CA0038.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:190:b::22) To PR3PR02MB6107.eurprd02.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|DBBPR02MB10580:EE_
X-MS-PublicTrafficType: Email
client-request-id: fd8aef9f-7173-4507-a3f7-e5640bb6d3f9
request-id: 02ffddbb-939b-4fd0-1d83-08df55c6d787
X-MS-Office365-Filtering-Correlation-Id: 02ffddbb-939b-4fd0-1d83-08df55c6d787
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|22082099003|10067099003|261009223027099003|261102123227099003|261021121427099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|18002099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	NsJlvGjq6Rc3/8gMcMXAh41Abe0kBb7dhfzkVLxT8vPpMrYbHFIbstYe+Pb+HK0zSXW3D8K1aTPslAtLzIRnspjdxmDsUxzIJOL4iaXhUJpU3jPw5wIcs+LB498CBmWrOo1+ukZ18OXV+aEJ7+HP1RldqkuNGguJBncwGlOyFsoGAfSRk4Lx2dkhTQvNQy+RRs8SRzoTGhaM1WbM06eczSZHaxf4bU78VcRj2IjpsX0Mj93uYVjePA01Kv/8HdC5tVZKqmtR8LgR75s3SB2nb+9hcCJrNJBT2W2DRWygAqRaD6zSBvxvWS2s+YKGdLO3U4I881xwvCD496pnvHzJVqu3uVFjOsMdxrBNDf99D0+hrX9ZckTVvX00qtXIeommvrKpS2xZUOzHL7Gy+eYA3yDh/djXxB4C3nbiDUekUkkbvLcDSD7CpPAW5IIWMKMnWRJuGaL5q34aHrLLaxere0YSin97bG3fxmTJP9q7MpLD3N6+0U1Bc4JqDWmwqlDcbylhGUil/owQhpmUkuj8WymnaXu5ek8QJEklRZFXKu+OJzuM0M8qsbZC7tf61HVuCl6SEFecXbekWribRsIfJRKmd6gNrTv8itj9WeYMhcuq5JWyIXdDcz3SQkSqGwToQSzeoDx8uq6oENRrVi7GAl8JUpVBppr41gxpVYm7XtY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(22082099003)(10067099003)(261009223027099003)(261102123227099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(18002099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YlZjVVJ1d2QwM2tUcjFQMy92QmNMbFJjb05nZmFzRVJtQUxqak11dGpmT2JP?=
 =?utf-8?B?bUllTS83bkNBQXpuTkdERHM5MCttYy9TMXV0WTR3Nmx0TmdueGUvYlVvSGhz?=
 =?utf-8?B?aVNsOTl5RDBkNHoxc2UzYTRVT3hHNmlZSFl4M3plZm1DTkVCK2VXZU1NWEM3?=
 =?utf-8?B?S0V6TCtQcVBtVkprbWYyTHFaTzZqdk94WCtHbEY1WFFQV3QwS09vcS9NN1c4?=
 =?utf-8?B?eXRQTEdsSC9nVVlVelJXd29BZmhzL2hDL1hXWnlkam5IaTlzVExEYU5RUCtI?=
 =?utf-8?B?RlVsbU1GamJ5T3UrZ2dlbm16S3AxSXY4TmU0NzZPT0pyUExuZkJqSjQ3Vm84?=
 =?utf-8?B?N2ZjeEVGeFVJd2s0ODdTYlo4bFhIcnYzMmIrcTNGbEdkMm84RC9idFl3QlJW?=
 =?utf-8?B?SDVoVnJFdk5CdUhQV2tuWGZpK2QwdEF4Rm83NTMxS2wvZy9VeGd4SXdHMEF6?=
 =?utf-8?B?NkpzbzBmVGx4WXg0OWRaanNOTWovS0VQZlhvZU5wSWdxc0lVdHRvOEJoUTF3?=
 =?utf-8?B?VVlEWDlBNVQ2WkJrMHBRMDFjcElXTlhXQmNUd3BnYmRSK3U4VHZ4S0Q1eVh0?=
 =?utf-8?B?aDNLUkFkREJLTll1SnRSeHUrWlVDenpGVUpYcXNuRSt3VzA5NmN3YXFPWWMr?=
 =?utf-8?B?RE9IMXI0bS9HNHVWZXZ6UUxucFlHSXFwUHBkUTNJblFCWlBxMDdkR3FnTmIx?=
 =?utf-8?B?cjN5U3hLRnNxRDVETExVZ3J5ZDZybVRXZUo0dEpBYWNuNE9aL0tmaU1wOXJa?=
 =?utf-8?B?bE1XZGtNMENtTnJ2WndWSjJvVmtTM0J3RVkxdEtBUi9ZdXMwaFcwRXJpNmE1?=
 =?utf-8?B?SGE0ZG82NnRzSFdZK2s5Qmxqa1BSKy9hUVJQcFdrdjk3WGU4a3E0eUR0OGt5?=
 =?utf-8?B?cWU0dENYR1BZNzdwYU1xM21mb084T3VXUG1SYXpJVHFyTXE3dU8xdGdJQ28v?=
 =?utf-8?B?eitabjRVMEZUN2orcTJxay9jWkM0MVQ0SUVwZHZOdE5Lem4vZ2RUYjBLLytC?=
 =?utf-8?B?a05LK0ZwZFRNekIxTldMempjT1JENXpUMmdVam53Uk4raU9ZVXR2OGhYNE5U?=
 =?utf-8?B?TmJYSDRFem54NHlqSlpyL3lMTVgxTG9iRHZHM2VFNTlqbEFTZ1lTaHh3NUtF?=
 =?utf-8?B?dkVJMXpoTkxFRHhzNHVnNWxTNUdvQkkzcWxZaC8ycUFpWGxvQlV4QWsyRnFy?=
 =?utf-8?B?K1NHbWxiZjk5c0J6RWRIL1RnOFhHNm5pWTBQK3NSRE44SkpiS3J0Sjd5dzdj?=
 =?utf-8?B?TDNOUHZUVHJJc24xVTh2Vis4RG9sTUVUWUZzeng4MDJkRGQzS1FGSlh3ME9l?=
 =?utf-8?B?ZWhucDFNeGFyWG9xcXRkU1VqNktveitxL3ZyeEt2N0wyU3E5ZHhRbHlOeS9z?=
 =?utf-8?B?ZzViRGkrMEZmRmJ0a0JlQThEUDN6ejVlQ2hDUWNURS9mNE5xOEdjUndMT0hI?=
 =?utf-8?B?dk5NaWZnbG5qY0lZS0hUb2k3NEh0cUMyZ1pCbzVNSGNqV1JWc29OMUw3Z2tN?=
 =?utf-8?B?aUlZRGMvYW1GMjlvQ1diTHozY3c5Q3EvNDZqYWdvK21Va0RpOEZzMnFUaXRt?=
 =?utf-8?B?QldrTXBSOWJoM1FPcWgzai85VFhMOHZpcWFVNkpXYjBDT2g1RkJJUU9SUkoz?=
 =?utf-8?B?SjhCSGNrUlhUMU9za09SSklRb2RpTTNYL0gzQ1ZRU29pSWIvVy9aV3FMV1Jj?=
 =?utf-8?B?VkNjWTJKSjZWZDl0VXJDMWNzbEtjS0dqbDhRT0Q5UlRlWGxHeS9tRTREanpK?=
 =?utf-8?B?Zi9wbFRXcmt2NDN3K0RPTklyV2NqUkhJdUd4R3hkcnN1V2krWkRoWm5sSFJL?=
 =?utf-8?B?QkVET2J5S29oNk00RUJBUSsvanZlZjZMSHZ1dERpaVlBanAzYTFFSm41Mks4?=
 =?utf-8?B?d29TOVlzMjdMQkRsNkRYSkN0VzhzRklBenpSQzhtSmFTNHdHRWRYckpIRms2?=
 =?utf-8?B?T3RsK3luQ2J4eXdwWTZzTkEybUw4VG5VV0hqWXdlY1lxdENnTm1Bdk5RSXZn?=
 =?utf-8?B?THNiVStVY0ZweGo5MkNvN01ua2R5L0xOMWVtZ3FEbm50bjFBb0tIdTNWdnhF?=
 =?utf-8?B?N0U4NElpcDlZL2pvcmI3eWJJWlFaWitXOFI1YmNDNy9wSXlGeGc5ZEpHczFX?=
 =?utf-8?B?Q1lRbTllY0V5SDZpZUJtL2VYZHBBUnJZdmFLZjl4K2JWaUNQc3F3b0NBT3pC?=
 =?utf-8?B?OUtteGo1eEZTZ1p5ZjlIK2dZeXg2dVNqR3BBaXJzeUV2VDdDUVJ4T3BMNXQ3?=
 =?utf-8?B?YU5zNHBwVHRnb2dxUlNhamJ5RG5aZEE2bi93K3RHa2s3UGowMnNTNG54YlBa?=
 =?utf-8?B?bDd0N25mTW1CMEs4TUhUZGx6NGdZSTgyb2QrMDVzRHlWQytqWTltUT09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 02ffddbb-939b-4fd0-1d83-08df55c6d787
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:34:22.1424
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8mg52NCb1KQkJ8DYbQ1p7mj518UsEHv229dygoHhEpCTLMDYBWcsz3ClBcJS9Im73JXwSO6V4gfr+K3Gj9AD5Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR02MB10580

The status property should be last and be preceded by a blank line,
and all child nodes should be separated by a blank line. Add where
applicable, to fix warnings from dt-check-style in strict mode like:

  samsung/exynos3250.dtsi:51: [required-blank-lines] "status" must be preceded by a blank line
  samsung/exynos3250.dtsi:60: [required-blank-lines] child node must be preceded by a blank line

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250.dtsi | 65 +++++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)

diff --git a/arch/arm/boot/dts/samsung/exynos3250.dtsi b/arch/arm/boot/dts/samsung/exynos3250.dtsi
index 86a229c2d14e..393436a90358 100644
--- a/arch/arm/boot/dts/samsung/exynos3250.dtsi
+++ b/arch/arm/boot/dts/samsung/exynos3250.dtsi
@@ -48,6 +48,7 @@ bus_dmc: bus-dmc {
 		clocks = <&cmu_dmc CLK_DIV_DMC>;
 		clock-names = "bus";
 		operating-points-v2 = <&bus_dmc_opp_table>;
+
 		status = "disabled";
 
 		bus_dmc_opp_table: opp-table {
@@ -57,18 +58,22 @@ opp-50000000 {
 				opp-hz = /bits/ 64 <50000000>;
 				opp-microvolt = <800000>;
 			};
+
 			opp-100000000 {
 				opp-hz = /bits/ 64 <100000000>;
 				opp-microvolt = <800000>;
 			};
+
 			opp-134000000 {
 				opp-hz = /bits/ 64 <134000000>;
 				opp-microvolt = <800000>;
 			};
+
 			opp-200000000 {
 				opp-hz = /bits/ 64 <200000000>;
 				opp-microvolt = <825000>;
 			};
+
 			opp-400000000 {
 				opp-hz = /bits/ 64 <400000000>;
 				opp-microvolt = <875000>;
@@ -81,6 +86,7 @@ bus_fsys: bus-fsys {
 		clocks = <&cmu CLK_DIV_ACLK_200>;
 		clock-names = "bus";
 		operating-points-v2 = <&bus_leftbus_opp_table>;
+
 		status = "disabled";
 	};
 
@@ -89,6 +95,7 @@ bus_isp: bus-isp {
 		clocks = <&cmu CLK_DIV_ACLK_266>;
 		clock-names = "bus";
 		operating-points-v2 = <&bus_isp_opp_table>;
+
 		status = "disabled";
 
 		bus_isp_opp_table: opp-table {
@@ -97,15 +104,19 @@ bus_isp_opp_table: opp-table {
 			opp-50000000 {
 				opp-hz = /bits/ 64 <50000000>;
 			};
+
 			opp-80000000 {
 				opp-hz = /bits/ 64 <80000000>;
 			};
+
 			opp-100000000 {
 				opp-hz = /bits/ 64 <100000000>;
 			};
+
 			opp-200000000 {
 				opp-hz = /bits/ 64 <200000000>;
 			};
+
 			opp-300000000 {
 				opp-hz = /bits/ 64 <300000000>;
 			};
@@ -117,6 +128,7 @@ bus_lcd0: bus-lcd0 {
 		clocks = <&cmu CLK_DIV_ACLK_160>;
 		clock-names = "bus";
 		operating-points-v2 = <&bus_leftbus_opp_table>;
+
 		status = "disabled";
 	};
 
@@ -125,6 +137,7 @@ bus_leftbus: bus-leftbus {
 		clocks = <&cmu CLK_DIV_GDL>;
 		clock-names = "bus";
 		operating-points-v2 = <&bus_leftbus_opp_table>;
+
 		status = "disabled";
 	};
 
@@ -133,6 +146,7 @@ bus_mcuisp: bus-mcuisp {
 		clocks = <&cmu CLK_DIV_ACLK_400_MCUISP>;
 		clock-names = "bus";
 		operating-points-v2 = <&bus_mcuisp_opp_table>;
+
 		status = "disabled";
 
 		bus_mcuisp_opp_table: opp-table {
@@ -141,15 +155,19 @@ bus_mcuisp_opp_table: opp-table {
 			opp-50000000 {
 				opp-hz = /bits/ 64 <50000000>;
 			};
+
 			opp-80000000 {
 				opp-hz = /bits/ 64 <80000000>;
 			};
+
 			opp-100000000 {
 				opp-hz = /bits/ 64 <100000000>;
 			};
+
 			opp-200000000 {
 				opp-hz = /bits/ 64 <200000000>;
 			};
+
 			opp-400000000 {
 				opp-hz = /bits/ 64 <400000000>;
 			};
@@ -161,6 +179,7 @@ bus_mfc: bus-mfc {
 		clocks = <&cmu CLK_SCLK_MFC>;
 		clock-names = "bus";
 		operating-points-v2 = <&bus_leftbus_opp_table>;
+
 		status = "disabled";
 	};
 
@@ -169,6 +188,7 @@ bus_peril: bus-peril {
 		clocks = <&cmu CLK_DIV_ACLK_100>;
 		clock-names = "bus";
 		operating-points-v2 = <&bus_peril_opp_table>;
+
 		status = "disabled";
 
 		bus_peril_opp_table: opp-table {
@@ -177,9 +197,11 @@ bus_peril_opp_table: opp-table {
 			opp-50000000 {
 				opp-hz = /bits/ 64 <50000000>;
 			};
+
 			opp-80000000 {
 				opp-hz = /bits/ 64 <80000000>;
 			};
+
 			opp-100000000 {
 				opp-hz = /bits/ 64 <100000000>;
 			};
@@ -191,6 +213,7 @@ bus_rightbus: bus-rightbus {
 		clocks = <&cmu CLK_DIV_GDR>;
 		clock-names = "bus";
 		operating-points-v2 = <&bus_leftbus_opp_table>;
+
 		status = "disabled";
 	};
 
@@ -203,6 +226,7 @@ cluster0 {
 				core0 {
 					cpu = <&cpu0>;
 				};
+
 				core1 {
 					cpu = <&cpu1>;
 				};
@@ -262,18 +286,22 @@ opp-50000000 {
 			opp-hz = /bits/ 64 <50000000>;
 			opp-microvolt = <900000>;
 		};
+
 		opp-80000000 {
 			opp-hz = /bits/ 64 <80000000>;
 			opp-microvolt = <900000>;
 		};
+
 		opp-100000000 {
 			opp-hz = /bits/ 64 <100000000>;
 			opp-microvolt = <1000000>;
 		};
+
 		opp-134000000 {
 			opp-hz = /bits/ 64 <134000000>;
 			opp-microvolt = <1000000>;
 		};
+
 		opp-200000000 {
 			opp-hz = /bits/ 64 <200000000>;
 			opp-microvolt = <1000000>;
@@ -448,6 +476,7 @@ rtc: rtc@10070000 {
 			interrupts = <GIC_SPI 73 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 74 IRQ_TYPE_LEVEL_HIGH>;
 			interrupt-parent = <&pmu_system_controller>;
+
 			status = "disabled";
 		};
 
@@ -458,6 +487,7 @@ tmu: tmu@100c0000 {
 			clocks = <&cmu CLK_TMU_APBIF>;
 			clock-names = "tmu_apbif";
 			#thermal-sensor-cells = <0>;
+
 			status = "disabled";
 		};
 
@@ -517,6 +547,7 @@ jpeg: codec@11830000 {
 			assigned-clock-rates = <0>, <150000000>;
 			assigned-clock-parents = <&cmu CLK_DIV_MPLL_PRE>;
 			iommus = <&sysmmu_jpeg>;
+
 			status = "disabled";
 		};
 
@@ -542,6 +573,7 @@ fimd: fimd@11c00000 {
 			power-domains = <&pd_lcd0>;
 			iommus = <&sysmmu_fimd0>;
 			samsung,sysreg = <&sys_reg>;
+
 			status = "disabled";
 		};
 
@@ -557,6 +589,7 @@ dsi_0: dsi@11c80000 {
 			clock-names = "bus_clk", "pll_clk";
 			#address-cells = <1>;
 			#size-cells = <0>;
+
 			status = "disabled";
 		};
 
@@ -578,6 +611,7 @@ hsotg: usb@12480000 {
 			clock-names = "otg";
 			phys = <&exynos_usbphy 0>;
 			phy-names = "usb2-phy";
+
 			status = "disabled";
 		};
 
@@ -590,6 +624,7 @@ mshc_0: mmc@12510000 {
 			fifo-depth = <0x80>;
 			#address-cells = <1>;
 			#size-cells = <0>;
+
 			status = "disabled";
 		};
 
@@ -602,6 +637,7 @@ mshc_1: mmc@12520000 {
 			fifo-depth = <0x80>;
 			#address-cells = <1>;
 			#size-cells = <0>;
+
 			status = "disabled";
 		};
 
@@ -614,6 +650,7 @@ mshc_2: mmc@12530000 {
 			fifo-depth = <0x80>;
 			#address-cells = <1>;
 			#size-cells = <0>;
+
 			status = "disabled";
 		};
 
@@ -624,6 +661,7 @@ exynos_usbphy: usb-phy@125b0000 {
 			clocks = <&cmu CLK_USBOTG>, <&cmu CLK_SCLK_UPLL>;
 			clock-names = "phy", "ref";
 			#phy-cells = <1>;
+
 			status = "disabled";
 		};
 
@@ -653,6 +691,7 @@ adc: adc@126c0000 {
 			clocks = <&cmu CLK_TSADC>, <&cmu CLK_SCLK_TSADC>;
 			#io-channel-cells = <1>;
 			samsung,syscon-phandle = <&pmu_system_controller>;
+
 			status = "disabled";
 		};
 
@@ -685,6 +724,7 @@ gpu: gpu@13000000 {
 				 <&cmu CLK_SCLK_G3D>;
 			clock-names = "bus", "core";
 			power-domains = <&pd_g3d>;
+
 			status = "disabled";
 			/* TODO: operating points for DVFS, assigned clock as 134 MHz */
 		};
@@ -717,6 +757,7 @@ serial_0: serial@13800000 {
 			clock-names = "uart", "clk_uart_baud0";
 			pinctrl-names = "default";
 			pinctrl-0 = <&uart0_data &uart0_fctl>;
+
 			status = "disabled";
 		};
 
@@ -728,6 +769,7 @@ serial_1: serial@13810000 {
 			clock-names = "uart", "clk_uart_baud0";
 			pinctrl-names = "default";
 			pinctrl-0 = <&uart1_data>;
+
 			status = "disabled";
 		};
 
@@ -739,6 +781,7 @@ serial_2: serial@13820000 {
 			clock-names = "uart", "clk_uart_baud0";
 			pinctrl-names = "default";
 			pinctrl-0 = <&uart2_data>;
+
 			status = "disabled";
 		};
 
@@ -752,6 +795,7 @@ i2c_0: i2c@13860000 {
 			clock-names = "i2c";
 			pinctrl-names = "default";
 			pinctrl-0 = <&i2c0_bus>;
+
 			status = "disabled";
 		};
 
@@ -765,6 +809,7 @@ i2c_1: i2c@13870000 {
 			clock-names = "i2c";
 			pinctrl-names = "default";
 			pinctrl-0 = <&i2c1_bus>;
+
 			status = "disabled";
 		};
 
@@ -778,6 +823,7 @@ i2c_2: i2c@13880000 {
 			clock-names = "i2c";
 			pinctrl-names = "default";
 			pinctrl-0 = <&i2c2_bus>;
+
 			status = "disabled";
 		};
 
@@ -791,6 +837,7 @@ i2c_3: i2c@13890000 {
 			clock-names = "i2c";
 			pinctrl-names = "default";
 			pinctrl-0 = <&i2c3_bus>;
+
 			status = "disabled";
 		};
 
@@ -804,6 +851,7 @@ i2c_4: i2c@138a0000 {
 			clock-names = "i2c";
 			pinctrl-names = "default";
 			pinctrl-0 = <&i2c4_bus>;
+
 			status = "disabled";
 		};
 
@@ -817,6 +865,7 @@ i2c_5: i2c@138b0000 {
 			clock-names = "i2c";
 			pinctrl-names = "default";
 			pinctrl-0 = <&i2c5_bus>;
+
 			status = "disabled";
 		};
 
@@ -830,6 +879,7 @@ i2c_6: i2c@138c0000 {
 			clock-names = "i2c";
 			pinctrl-names = "default";
 			pinctrl-0 = <&i2c6_bus>;
+
 			status = "disabled";
 		};
 
@@ -843,6 +893,7 @@ i2c_7: i2c@138d0000 {
 			clock-names = "i2c";
 			pinctrl-names = "default";
 			pinctrl-0 = <&i2c7_bus>;
+
 			status = "disabled";
 		};
 
@@ -860,6 +911,7 @@ spi_0: spi@13920000 {
 			pinctrl-names = "default";
 			pinctrl-0 = <&spi0_bus>;
 			fifo-depth = <256>;
+
 			status = "disabled";
 		};
 
@@ -877,6 +929,7 @@ spi_1: spi@13930000 {
 			pinctrl-names = "default";
 			pinctrl-0 = <&spi1_bus>;
 			fifo-depth = <64>;
+
 			status = "disabled";
 		};
 
@@ -890,6 +943,7 @@ i2s2: i2s@13970000 {
 			dma-names = "tx", "rx";
 			pinctrl-0 = <&i2s2_bus>;
 			pinctrl-names = "default";
+
 			status = "disabled";
 		};
 
@@ -902,24 +956,28 @@ pwm: pwm@139d0000 {
 				     <GIC_SPI 107 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 108 IRQ_TYPE_LEVEL_HIGH>;
 			#pwm-cells = <3>;
+
 			status = "disabled";
 		};
 
 		ppmu_dmc0: ppmu@106a0000 {
 			compatible = "samsung,exynos-ppmu";
 			reg = <0x106a0000 0x2000>;
+
 			status = "disabled";
 		};
 
 		ppmu_dmc1: ppmu@106b0000 {
 			compatible = "samsung,exynos-ppmu";
 			reg = <0x106b0000 0x2000>;
+
 			status = "disabled";
 		};
 
 		ppmu_cpu: ppmu@106c0000 {
 			compatible = "samsung,exynos-ppmu";
 			reg = <0x106c0000 0x2000>;
+
 			status = "disabled";
 		};
 
@@ -928,6 +986,7 @@ ppmu_rightbus: ppmu@112a0000 {
 			reg = <0x112a0000 0x2000>;
 			clocks = <&cmu CLK_PPMURIGHT>;
 			clock-names = "ppmu";
+
 			status = "disabled";
 		};
 
@@ -936,6 +995,7 @@ ppmu_leftbus: ppmu@116a0000 {
 			reg = <0x116a0000 0x2000>;
 			clocks = <&cmu CLK_PPMULEFT>;
 			clock-names = "ppmu";
+
 			status = "disabled";
 		};
 
@@ -944,6 +1004,7 @@ ppmu_camif: ppmu@11ac0000 {
 			reg = <0x11ac0000 0x2000>;
 			clocks = <&cmu CLK_PPMUCAMIF>;
 			clock-names = "ppmu";
+
 			status = "disabled";
 		};
 
@@ -952,6 +1013,7 @@ ppmu_lcd0: ppmu@11e40000 {
 			reg = <0x11e40000 0x2000>;
 			clocks = <&cmu CLK_PPMULCD0>;
 			clock-names = "ppmu";
+
 			status = "disabled";
 		};
 
@@ -960,6 +1022,7 @@ ppmu_fsys: ppmu@12630000 {
 			reg = <0x12630000 0x2000>;
 			clocks = <&cmu CLK_PPMUFILE>;
 			clock-names = "ppmu";
+
 			status = "disabled";
 		};
 
@@ -968,6 +1031,7 @@ ppmu_g3d: ppmu@13220000 {
 			reg = <0x13220000 0x2000>;
 			clocks = <&cmu CLK_PPMUG3D>;
 			clock-names = "ppmu";
+
 			status = "disabled";
 		};
 
@@ -976,6 +1040,7 @@ ppmu_mfc: ppmu@13660000 {
 			reg = <0x13660000 0x2000>;
 			clocks = <&cmu CLK_PPMUMFC_L>;
 			clock-names = "ppmu";
+
 			status = "disabled";
 		};
 	};

-- 
2.43.0

