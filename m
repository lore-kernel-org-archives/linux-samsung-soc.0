Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796632716;
	b=03z3vQ34iOqWAq3eMoi3Ltm9wru4OVsIVDKmtrkoZN++WqItCp5oy9ezaA+uOtGx+9QN
	 63K+DU5xbizE80PWX0N6jZAFvypCA2peBY+YcYTkNGKRgrscAMGqzQKMSkke3mmDCgWYx
	 QGUtqB6G1IOKyGXHgw01S+oHTWpTgCLWgPZBTeRrhiOFtAvM++XbTXEAVbYVZHJQ7WFRj
	 VC7O+qWz6R6tTx5MDNEtvpz7ipoPoMlqsQEnOZBKFYm89TBkpi9TwhDXIFS8aUiND0wSm
	 0bl1GwvXQ3eIVAmPlnOz9LzE20yL8gmodpE2VCyWFeHx5fCY3J8WH+LtSDxhMuy/9uA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632716;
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
	bh=2aRYP7ehrW0jFfyLGUb2BvyTjST5UytCqTYiwugt1pQ=;
	b=rNHlfItYPJMG7kn/LauOW5k4+Zyh0a0sfXqaH9hnPw8FIHNLSh7mmtoNcpXA4sKe1LH8
	 XNZcq87SS1/hyEXcSs1DZLUdLMRy7TCsaVSsITgOq/FTWp9c3tOAto4rhUi5aO1YKzN2k
	 qe6h371xq8OHdM+Y9XtS1iXrx3faEhxPdvTpBPa96EDSiky1Cyqmhd6ltiowZm30BS8cG
	 jRWsKyPdNJ3pVVHU9H/ugBWAHJ5WFaZw8COVxU7EY1a60YOtAJqCOdO3tlyuB7HaNTNNe
	 QGLEr7YazOmRr5LRYYRbrR2Pt+JUWNdnQkGR0ZOeSj4bJuhwiWpqAg/kBQSr//0b0kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=g+2mJtYo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.48
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012048.outbound.protection.outlook.com [52.101.66.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB2CD606A6A8;
	Mon,  7 Dec 2026 08:38:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB2CD606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=g+2mJtYo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZbmwP2CeBFT6rLv9Dur7IeCyMR3B0MmdXnXCMYVTQVO15cdmy40IZBur+p7W9Q3K0kaDAe5eY19dHNGAwj8nBge6hMd3QqOuwRjZWgLLx03E3lX64rnibA0JcGepmZY7dt7up8kLtru/3JNmcdoDBPrE+YQqjuWcIRl5rmBCjF0gclZ2noZH0lThJyBNlS2KQRFnwpco0s4I57Y0klBmATfYSEZ3vb4Q9C7syJwielHORw/9Vyezuf/zIolybDZc8AuzTz7manYhTc0bFsprJCcetVbljWx7ez6iNH7SXEuYbAo3onY+4KPmpdMSXSpdwNGwJHyF0gj3mf1DHPIYRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2aRYP7ehrW0jFfyLGUb2BvyTjST5UytCqTYiwugt1pQ=;
 b=WNvZlT4CAmg9BF7iX+f2kFuu+YO99FlqRcAsA/LHk0GxgRdRsL3JIxGsK1oXH4KSQx/5AWT8ht4TATdnO3IOlA0lxHutoCKPtNj5r+D2/65H0vR+6AfWn+Vdj49msYijYs7ANqobaHTQKSrmIfX+5q/f54vfMmxRvGxUFOuJbVopNsXHfY98Nb05nMs3nHiRZ2SZ5CQheINH8WbGeFotLeQIe+1pO6uyht08fxaGSdIqKps43N7pwBakj7iLfGFv24/5jLjixwB8c/YENzdlMVXhOTqwWvbgLVfN3qIUCr6zPcGVUCHibBFihqxS81GMHZppqfJWt9L8YIaGxFJYmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2aRYP7ehrW0jFfyLGUb2BvyTjST5UytCqTYiwugt1pQ=;
 b=g+2mJtYoFDlfly9v/IA0pZwDtGv6CZuXGP/38DIZO9RRPuXYOk+5j9h+NsmZXCnHbvPJMQsWhB1fiAO2vIOA42IgmwWpfE/5tysCr7BG99Q52pbubOCbYM6gI1Gcl7lU6Qctb32qWjWLyJbZMsHYvsXfJsobhfcjhV99VZBV7qs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by DU2PR02MB10087.eurprd02.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 08:38:32 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 08:38:31 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Mon, 07 Dec 2026 09:36:34 +0100
Subject: [PATCH 21/22] ARM: dts: samsung: exynos3250-monk: sort all
 properties
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-exynos-arm-cleanup2-v1-21-d703c6e16ec3@grimler.se>
References: <20261207-exynos-arm-cleanup2-v1-0-d703c6e16ec3@grimler.se>
In-Reply-To: <20261207-exynos-arm-cleanup2-v1-0-d703c6e16ec3@grimler.se>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: kernel@axis.com, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Henrik Grimler <henrik.grimler@axis.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2890; i=henrik@grimler.se;
 h=from:subject:message-id; bh=YCbWbYS2jAKCa00tVhryy07oiHpLsYkjkWcesXvaUZ8=;
 b=owEBbQGS/pANAwAKAbAHbkkLcWFrAcsmYgBrFnBQxUm/dC+e8iIFdz8fiSWzSA50+jWktRz7o
 9VpjouXRJ2JATMEAAEKAB0WIQQsfymul4kfZBmp4s2wB25JC3FhawUCaxZwUAAKCRCwB25JC3Fh
 ayisCACxoUqPxxpqtz/9l/KOF2g07rR/dieqTX43g4wS9L1essrsiFtGw/nL1uT3sTASzHodyRH
 nlVcUg6ZT2itZopClj1zzY6AaSXxEFe7vkET1FcJgKln2aVszFCThOQvGOtKixPT+5Ioz3SOmhE
 7/T/dBEJvMpmQs620ZcG7g+X+zoRtERTFq960+xOVOJUuC3v7BGiRRztMmFBYBzG0Z8qJ849WHm
 DhaoJQyF/wET3uAARyAQGLgcZpUXNW8S4VKurnoITBRL/1t4oQdmEe+P4DI1taqMF4xorCEeXmd
 kjwLXRe3OsugT5CZCBGSjFVPkEEHrPbIV4ixLfHHSJJRA36h
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: OS6P279CA0040.NORP279.PROD.OUTLOOK.COM
 (2603:10a6:e10:32::9) To PR3PR02MB6107.eurprd02.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|DU2PR02MB10087:EE_
X-MS-PublicTrafficType: Email
client-request-id: baac7b76-bbc5-4afa-b4b0-a9a696cd70e7
request-id: d59c0a7c-d92e-4792-a638-08df543d7963
X-MS-Office365-Filtering-Correlation-Id: d59c0a7c-d92e-4792-a638-08df543d7963
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|11063799006|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261021135927099003|261021123027099003|261026121527099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ZsuC+BNdJwKzJUIiIo4ZYhKCcaVgCYBkVxm2udUhQjRKVGz1DNoFRsNvkV7UrgM7ZKawbep8MYeGa4pFC2B5qoEx3IUHm0qML9RvucbEQKQ0M26A3C/J+maSQCol2VdQSwXXzrX8fdmvnoK/aZN+kcvrd7BAJmXTB7QIUTYnnIsnt+W/xrKesXNZhvOcjRcu77H+WcVFWuOUevqa6uAIBKiu79yD0OE3Q94sZFC5MiUrj0NPphRAt/U/zkfHPjwLa9KoRXq920oBeFke8MKhIcr3qJkeN+8tSMaEXu9rk1kNgJ6PFXYPqzHXJ7ZX3gMdhuS7JlzBnY4Bi4p7hvfPfZCYksV0F8FGqleME2k4Dlie0onxDODOEXgjnOcly6sIN14Wo6ugEzRnyq8xEZpK/4rCzb/N0JZF9vQzt3+Jbpd7FGDtobqU1eGz6mCJ4N2hzXbpe/LpAcpF/mNbt+qSR4uXsGbITnTtY9FM9bx63E46CB104jD8fZhv7Rl05oYwq8gLw79oi2y5yC0v9gEaegjw0imsGmnjNBWaYw+wOZGt48S6Qd5R05XOk8XnbOKXij1pjZvTiEvGUMYOA4KpPwDhA0Ff0JgAl6bp3uN7hkmv5BaQPBoHafT12/z/olW4czCipZoqduJ4X0mnJxHFNN6b8fM9iLUsaC7RPWlB4RM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261021135927099003)(261021123027099003)(261026121527099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?R2RMenRiS3BZZjR2NGYzbVZNajQ1TW5aV0dOWXFqUGF3V090Y2t1ZzJlbXJD?=
 =?utf-8?B?RWRjMW9WMk5rSnAxaUswQmF1b1JlRU15YU11Vnp2SmF3SUt4WHNyZ2dJOHNW?=
 =?utf-8?B?T2Q1blZKYUljcjh6VUp0M0RMaGdBQ1Z5bWtWT1FWbTc4NmlsOFYzWmtrR3hI?=
 =?utf-8?B?K0VnQXFlRS9aOHFVQzhHWFp2cDhxdnZPUFdoaTlkWENsRVYxUzZudTlkZkFz?=
 =?utf-8?B?RXVQbjc1WGdTVVUyaERtZkhCMVp2NVg3UDZMRWhKSEhhV2drSVNzN2M3YXJF?=
 =?utf-8?B?aC8yV3l1dU9tOHpOL3dKM09yUGFVSm9LWnF3bTNIWmRoR2RjREVkOFpxWnVj?=
 =?utf-8?B?Ukhma1pHY2FtdjFjSUFrdWxoUFRHQ0YvOVc3ZUdzWmdiRkhLeFgrNGtNdCtQ?=
 =?utf-8?B?OE1MS2c4WUE0VnNsTVRReEVlQTBielU1ZE9sTW9GYmNJQ3J6ZEkxa3JWeVl3?=
 =?utf-8?B?dlhYOGhQaDlKRDFHZWs4ZU5lTDg5OTFsT1htbzUwTEx2TG94bXRHZHlUVGFF?=
 =?utf-8?B?ZkJna3U3MkJNaFBJNWxmeTlyM1h2akJkdTN0OUpaNS8vczhsSDlrMWhUR01E?=
 =?utf-8?B?aUtvU1hwZXRKRVMxdnIvNjZvTC9jblZ2eWVSczdkZnBveGtlS0x1T2VHaE9J?=
 =?utf-8?B?MVdkcXdUeXhBb2pkRnNIWDBuRnE1QlByblM1MWxMVDVRWERzeHg2dzVQOVhk?=
 =?utf-8?B?TFNEMGNSOE41K2dJVGVqMmR5Q3hJNitVRHQxRzY5VkZqV1VsWE9BaEY5a0xt?=
 =?utf-8?B?MGFQZXhiRzJESzhWR1F4dXpkWm9ZU1JXRnRwV0ZiVmczbVJ4V2dIK1BqNSsr?=
 =?utf-8?B?UGVaTHlLalpKbmh4OGpzSUlVcHNIZVdKeUFUWEFFTjVBTGpHL3k5engvTDlO?=
 =?utf-8?B?Y2F2VmRkWEgxZXErY0JnT2JRMTl2WThEQlBJWnpvTGZ3eGdFZ0p0QUFoY2dU?=
 =?utf-8?B?amtabkJSS2k5WXRJTlBzUWdMbFZRVHJUMldZK2pkSDZYbzdkRmxHbU1xOE11?=
 =?utf-8?B?OUswSlR2MW9hRHVsaXZHV1RVekRmbmZaN0VoYXhpOHpxQ0hlK0xra1IyOTgz?=
 =?utf-8?B?Zmo1U3ZhMWQ5UDhyY05vOVlxYTEwdCszbER3ZmhQR3g1czQ1dVlkYnk3amN6?=
 =?utf-8?B?K3hDcUNUSkZTK21pa1FZQVZ0NGVnRWtzTmUvNzRRVnhkR3lkdFRCQ2ZkK2po?=
 =?utf-8?B?TE9XcllUODF1YTE0ekt4Y2JDcm4yU0NhMFY3MEM1SS9rMGVEU2lKMzgxclhy?=
 =?utf-8?B?ZGsyOXhUdHczbUc4Q0lXMVFaeTl5UWFsQmdsd3JrbHBQclJTTFVEVWw5QWtG?=
 =?utf-8?B?UjVhaTZhcU9WWGpuZzFVbEFnSEdrMlN6MEE5aVlLYkNkckRQdlFXdDB0VHVM?=
 =?utf-8?B?YUpodEc3d1lsZlFKOWx4eSt3ak5nY29IZ0xUZVRRWVdIN3N0TmY3c3hvMWIx?=
 =?utf-8?B?aCthSmRuUXFpdDVyWndRV01JWndVVmNxbFcvTEFlNzJGV05Ua09FZUI5ekNh?=
 =?utf-8?B?ZzhXeHRhKzRsak1wMGxpWFp5ZDRLakN1M1M5REJFamhMVTZJcGFqUjhOQ0RT?=
 =?utf-8?B?aEZYY2x6TVNHMyt0SFhicW1Bei9JT2lJUHRXekJWbHlOZ0NveDRZT095a2xN?=
 =?utf-8?B?Q1FmSDdQQW1ORmZMK0tKb0RnYWMwdkg4akxxNVBta3BFY1ZYOTNsWStibmc4?=
 =?utf-8?B?dk85ZHQrbmF6YUNwQW1RUCtjSXgwU2UxNDE5NlFrVktTMDl0S0x0TWQ4RkZB?=
 =?utf-8?B?dlVmRnlMRGh1anpCaUlFU2dsVVNDT01nNldkdDdRN1kyN2VtUFJHR1RWOTJX?=
 =?utf-8?B?WHZtTnVVcnRveTVqOGRvZTFlWjBaVmVZcWNVOUJtUys0ZUNRQXRsUHNPMFRK?=
 =?utf-8?B?SHdMVVRveHA0VE94ZStBMW5NcnpTaXJTbkd2cVNXS1oyV3JWQVlYUCtYQnE3?=
 =?utf-8?B?VGhSTG02ZXZXcDdGU0ZGa3U2TmhLT01JS055eko2bGx3TzdIME0yMi9Nempt?=
 =?utf-8?B?YW9aSDM0OUNyUnlMaXFGWVZpYWR0N28vTml6RTRQUHlXVVRvZCtub3NBLzdj?=
 =?utf-8?B?Mkk0TlJBTlVkeUEyWlZGWU5nVUg2ZnBWZlFzdXRRankvU0ZvV0VqNlRiSnNM?=
 =?utf-8?B?ZmlGaHZsTzhkMGYyK3YvakV1NmJMK0RVNEtDRkQxUjRRSnpMT3B6UHRiSkdS?=
 =?utf-8?B?SDUrZ3l3Q0FKQTFtTzVXOWZ2NmdjOHlvK04rNUQvR3BFbDMxbmlicnpwZlhI?=
 =?utf-8?B?S3JZelZGS0RwMW1BV045MitQWC9NbGZSRG9KLzZLVUNpVUNtSHNxa29rdUFr?=
 =?utf-8?B?Y1ErTHBZcEFQM1BtY0p1K2FUb2c4dnNzL2lWbTFRUG1WMjA1eXc3QT09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d59c0a7c-d92e-4792-a638-08df543d7963
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:38:31.8441
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IdcC6gUmYkaVryxohRLowcAz63Q3ATShES6PbT9LzoM9Vc/5RDYtC8fVEDWzX3za/1PvFRDMan0sNc6IODOELQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR02MB10087

Vendor prefixed properties should be last, before the status property,
and the pinctrl-names properties should sort after pinctrl-0. Fixes
warnings from dt-check-style in strict mode like:

  samsung/exynos3250-monk.dts:433: [property-order] property 'reg' out of canonical order (should sort before 'interrupts')
  samsung/exynos3250-monk.dts:456: [property-order] property 'pinctrl-names' must be placed after 'pinctrl-0'
  samsung/exynos3250-monk.dts:456: [property-order] property 'pinctrl-0' out of canonical order (should sort before 'samsung,dw-mshc-ddr-timing')

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250-monk.dts | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250-monk.dts b/arch/arm/boot/dts/samsung/exynos3250-monk.dts
index f4bd6b251d0b..d4b6dd26c2aa 100644
--- a/arch/arm/boot/dts/samsung/exynos3250-monk.dts
+++ b/arch/arm/boot/dts/samsung/exynos3250-monk.dts
@@ -40,10 +40,10 @@ gpio-keys {
 
 		power-key {
 			gpios = <&gpx2 7 GPIO_ACTIVE_LOW>;
-			linux,code = <KEY_POWER>;
 			label = "power key";
 			debounce-interval = <10>;
 			wakeup-source;
+			linux,code = <KEY_POWER>;
 		};
 	};
 
@@ -65,9 +65,9 @@ i2c_max77836: i2c-8 {
 
 		max77836: pmic@25 {
 			compatible = "maxim,max77836";
+			reg = <0x25>;
 			interrupt-parent = <&gpx1>;
 			interrupts = <5 IRQ_TYPE_NONE>;
-			reg = <0x25>;
 			wakeup-source;
 
 			extcon {
@@ -206,9 +206,9 @@ &i2c_0 {
 
 	pmic@66 {
 		compatible = "samsung,s2mps14-pmic";
+		reg = <0x66>;
 		interrupt-parent = <&gpx0>;
 		interrupts = <7 IRQ_TYPE_LEVEL_LOW>;
-		reg = <0x66>;
 		wakeup-source;
 
 		s2mps14_osc: clocks {
@@ -428,9 +428,9 @@ &i2c_1 {
 
 	fuelgauge@36 {
 		compatible = "maxim,max77836-battery";
+		reg = <0x36>;
 		interrupt-parent = <&gpx1>;
 		interrupts = <2 IRQ_TYPE_LEVEL_LOW>;
-		reg = <0x36>;
 	};
 };
 
@@ -450,12 +450,12 @@ &mshc_0 {
 	clock-frequency = <100000000>;
 	max-frequency = <100000000>;
 	mmc-ddr-1_8v;
+	pinctrl-0 = <&sd0_cmd &sd0_bus1 &sd0_bus4 &sd0_bus8>;
+	pinctrl-names = "default";
+	bus-width = <8>;
 	samsung,dw-mshc-ciu-div = <1>;
 	samsung,dw-mshc-sdr-timing = <0 1>;
 	samsung,dw-mshc-ddr-timing = <1 2>;
-	pinctrl-names = "default";
-	pinctrl-0 = <&sd0_cmd &sd0_bus1 &sd0_bus4 &sd0_bus8>;
-	bus-width = <8>;
 
 	status = "okay";
 };
@@ -489,8 +489,8 @@ &xusbxti {
 };
 
 &pinctrl_0 {
-	pinctrl-names = "default";
 	pinctrl-0 = <&sleep0>;
+	pinctrl-names = "default";
 
 	sleep0: sleep-state {
 		PIN_SLP(gpa0-0, INPUT, DOWN);
@@ -543,8 +543,8 @@ sleep0: sleep-state {
 };
 
 &pinctrl_1 {
-	pinctrl-names = "default";
 	pinctrl-0 = <&initial1 &sleep1>;
+	pinctrl-names = "default";
 
 	initial1: initial-state {
 		PIN_IN(gpk2-0, DOWN, LV1);

-- 
2.43.0

