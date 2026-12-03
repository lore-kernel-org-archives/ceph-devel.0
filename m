Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796332000;
	b=plnSZAUTmq/gZNvk4AiezsZUTy6p8gDYWnv7cc57LP8Vfn1Ne/vSjgGOB0e3Sb/jLAPJ
	 QHZlhu3/dd5PVK6gqrJZh+Jq5q/bM7M1MPd2upIgIecT/JjcA2AVg6hwzf+iSZ5V3H3fd
	 33QiEGhgtdbn8i+JuOReSowZRHsK6dZDFxonkGDgygK/HWw9n5eYMaxOEC+xT8wysua1t
	 jZh7YKG1ocyRKHcePUaQU3//GM2wzvnsN02E/rWYpaaZf3NC88i4gQjLs/D8CaV0xEX/4
	 jlmjnoQXou/c0blrVuWXnmrDF6jMe8ksdvjhsWJ8LRWsYNG4f6gfWjEw50yMfQS13ww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332000;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-exchange-messagesentrepresentingtype:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ToABgiA3VzAWjD7TMARgtYRE2GaTxkt8w3q7QBk8zh0=;
	b=wKONuHl9nCoA83fkHJv2CmZCsjX72pHOP1hH7GWO1QlOVLca0el3S2kLzF5pVKLqugew
	 tgNP7AspUYv50O28xjZ4XvFdJ99sbWO3G5VKJVmy1pdNJGzD+nEDkrjFYZFOswzH/umiL
	 vvCE2z6fOaxI5yCLWTquEFhu3h3qcvAcR8SnAzkJMVJOtJ0g1AlT8sQ3OyqQLuyg/jsbR
	 i1KH9TvSyc/nnu/EIgtGNGQ/zVqkIO0eaS4Vl2mkoORBSrIAu3zCrvctOwxTqcQhJ+lb2
	 0hzKDLzHdDztHoQUYjW6QQJECgpBbnNtSKhua2+KHa7ugas3B9ivL9OaWnsj74KKNNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=OqGzgQok;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.10
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazolkn19013010.outbound.protection.outlook.com [52.103.33.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B429C606A33C;
	Thu,  3 Dec 2026 21:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B429C606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=OqGzgQok
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qdW6BOQTgAmwKYiQNmPzFuAZ1CVdUFzVUfTIedkoc5hYUgEASAQBU7z4XC+rln5kV2+iopU7Sqr5mskeQz7RbuZQoMceQaBJ1GH201JLM3nELyapIvgJhcqjtCo7lU2fftojmbd3M6SagnaSX/5p92XqYLguk2hgNlCDHEmrbn39unTkic+BfgGxv25Dhf4A5q6lFGxM4Chi2Ucs3ZQhCHrFxDV3T7Kti2iuzFXnDxtIgNHtJDnFEAnrOGb0McAuvV+Aby4b2nMGRRlaZZfzk2CnYkFBjHHY0NnIDIKFXepgDQ5GBCQcFZ9Q3Uf92ZzC9a05AicrZ7b3TqOh//ccUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ToABgiA3VzAWjD7TMARgtYRE2GaTxkt8w3q7QBk8zh0=;
 b=NkbU6A4/5mQaLXcSlewIKN7sj4Yw7oLz+vVU4j4X/oxEKnMjWqj8gnyQTcIz/LRGHLM0FIbmSuOhybTUns8yxVyXLn/sSXEvNzFTlZ5Rd34HjTm5tS4SVQYr3E/USVLGwBtyJdL0HNOFAk5p0hmoUFmJfCEkTA7vTjYXeSJ6CWlaMOpj4ISDvw4QHs3H2zxOwmz248q7Sf/rFok/6J5b7kHVWhB408FkVii3QEjhl0OiVKu9xaPDNFEztJXaqzYQkI1//j6q7wmXkc4HFEB3KLTVgKP5Mw6Day9x0iRkpPVpnda+Z9y2MyAQ4FhG+NUSTGw1dg4uQ0TXyy1sEspE+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ToABgiA3VzAWjD7TMARgtYRE2GaTxkt8w3q7QBk8zh0=;
 b=OqGzgQok9ScC9ogpWMlcfDilh0EJwWsfmZYRprKRFqU9Gt7m2aoH4UudZE1h7EU4qVcZ+1v/gHseNjV3C3SjVtLXrQ9a7fJ8QGBUF+UZ3FQ02B136mpbTqctNopkMFIu2j6DJ77aOvLcqlolcDPIzMRLbAJ5qkSkvCRPumkdc/5p8CIUeX8FOG8Ty5il1YV/sbFNl8JAD61e8nuEiylGeRdpfMycMlNMGid4bhcLLBqBERn+IMNQWlxKhdZaKsaha1qQRAzqZakS0etcE+dTpk5OMIkhu9glbpNUQg+sA54NVwbx4AxRdDotQj5Vxf5L4tBZiUujvTI12p1qvfJP7g==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by VI0P194MB2373.EURP194.PROD.OUTLOOK.COM (2603:10a6:800:252::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 21:06:36 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 21:06:36 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: Michael Bommarito <michael.bommarito@gmail.com>
CC: Viacheslav Dubeyko <Slava.Dubeyko@ibm.com>, "slava@dubeyko.com"
	<slava@dubeyko.com>, Ilya Dryomov <idryomov@gmail.com>, Alex Markuze
	<amarkuze@redhat.com>, "ceph-devel@vger.kernel.org"
	<ceph-devel@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: Re: [PATCH] ceph: bound num_split_inos and num_split_realms in
 ceph_handle_snap()
Thread-Topic: [PATCH] ceph: bound num_split_inos and num_split_realms in
 ceph_handle_snap()
Thread-Index: AQHdg2oua/Lmk5FRGUiXk8vAOuDrHg==
Date: Thu, 3 Dec 2026 21:06:36 +0000
Message-ID: <179633199559.40644.16064698474384532671@jamessawyer.co.uk>
References:
 <CAJJ9bXzUcYt5hT8ejxbFW0QwwHdQS=N_RmG8ZnU07=E2_L_P1g@mail.gmail.com>
In-Reply-To:
 <CAJJ9bXzUcYt5hT8ejxbFW0QwwHdQS=N_RmG8ZnU07=E2_L_P1g@mail.gmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|VI0P194MB2373:EE_
x-ms-office365-filtering-correlation-id: 1e112c3d-e885-4173-d5c4-08df51815108
x-ms-exchange-slblob-mailprops:
 ScCmN3RHayHq8QFbWW6Ra03gxaeZK6u4KJmdv0nQeRWWR6MTjE90StDGY09/fHw5UWDYwVN8sGbqQk7YjgXZh0wLjx7G34/yF7CoxG+nWZS/n+w8X8szIhd8H7XeVd4RIlm81vUqpt/q28cnQx5qS4F8rj3fCkG9Hr4i/nKAJs/3uXYAAA6AXcudnA+xzUFPyDCtyjgwuP3nv0S0Qc3oaFj4fyuff/zlgQNpX+XBKUiiDmhS3ahaVGN7Bk2b2xIkq8l6Z6x43+yMo93bfGnMM+MDRGZNhDywkMYw4Cm8pT5cSzzvCqtlxzZiboxJ9Md3Yn7mYIp6/TY7tvb1v+wiUPg/IwdaPPFgbIe6dMr8Iu9aGd1JUZD3TymoVwyZXUqRoAIez40FDScR1aXYSGQYgbCQU8qv1LngNLFtU5a12sCSN8ZTjprOJZPVU8YoT6rXMng5EaG+YLibibs+mMNftE95/yetK5iArTHVUz38AI2kMyPHl+3o0HQWmC8KnHURLbQmuF14G0qLCqBdPzINyPiNy51J0KBEv8MWNSOTnSnG+CbWXbUibAyyqnL9wWTqEaiJUE/hB3yvd7M8T69GeDKmsBzKVDyKqoQzCynt7D187LFCx0ClZkP9eLUO9jqEVs1u2sl/cNEYz0xbMBGmbhRcs388JP3lOUjnP3snG1+prU5RqbwbALtDsJfsEiGKhCSy+puc0s86X6xHLZNe8SXpVSaSyDX2HgWoXIOAWWU=
x-microsoft-antispam:
 BCL:0;ARA:14566002|4140399003|25010399006|39105399006|55001999006|24021099003|31061999003|8060799015|38102599003|8062599012|22141099003|19110799012|24121999003|37011999003|25031999004|12121999013|15080799012|22091999003|40105399003|102099032|3412199025|440099028;
x-microsoft-antispam-message-info:
 =?utf-8?B?NC9mbGJad1kvVUlYOEh5V1V6alJid1NvczNtTmsxcVVHK0VadUVTK1Z0akVm?=
 =?utf-8?B?SkFKc0EzaGNWdE9weGtxQ0wvU09tTkN6M0xmYm44NFlHUS95TWI4Z0xHa0Fm?=
 =?utf-8?B?YWtjY2EyNDA4R21mMkRuMHlHRmpCdVk1WEF0ZEhibUJzUHdnVEVaMnFkMzZj?=
 =?utf-8?B?TjQycWN1RitNWHlEaHFYK1BwVjV5UlIxTG5RMkROR2FiYVd2UFFQaENpRHhK?=
 =?utf-8?B?V0ZQV3dkREdGdWNLZ0dZV05DbC9CVUJ1U2QzKzBsUXdCWFRxVFhQUWRYc0R4?=
 =?utf-8?B?WmFBSnhveUFEbUZUeG5KNVZpUkVKZWFlNUV2ZnEvT3dTVDE2ckM4RnF4OU9O?=
 =?utf-8?B?eVBkYW5iWVpxZUF2SHlQRzNsWituc0F3bktzcWtWLzRTUU5rajRMWXRvK0VH?=
 =?utf-8?B?N3c1czczSVlwOVN3M1lLdm9mQnBmdlhZNWJZQXNpeGRXVXkzSnloZE9tL1Jw?=
 =?utf-8?B?KzRUeVU5MU5EcGJ5cHhEbU5QUnNSN1lnTGNYYXpxdEllZmVMbjNZWkVCNTZE?=
 =?utf-8?B?NGxNdEF6cHFJSTRyN2dhOEt4S3Fkc004enJhbjNCeU9CYmtSMVd6TkdyYVVa?=
 =?utf-8?B?OFdxOHBzT1diVTlWUWMvTEpudWxJVE5kK2VFSklmbTJJeWtXem5tQXE5ME1z?=
 =?utf-8?B?akxtZHBSOXdwSW05blpyb050Sk4xUlRJYUJvYUw4RWVGWUg0NkFxRFZQL213?=
 =?utf-8?B?NjhEZ0ZCMUQzU3hOYmJMekQvSXphRnJPQkd0NzdVSTZRZ0llVXUvOEo4Zmwy?=
 =?utf-8?B?TS81RmMvbmpsTWxGQytXcXVycmt6bEdxNEhocndLbDI3OGh4QWNSSjlJaFY5?=
 =?utf-8?B?czhwbFY1Y0NmTkFkRWt2QVlLMVhYQUZzRTJyMGFvcGlNSWl1bUlxQmxGa1NK?=
 =?utf-8?B?RmJpeG95ZkcvTVdRZXVOaGRxZ0NhYjNQeCtHUTl6eVRKeTd1K2hHUEdLMlFS?=
 =?utf-8?B?OUN3YThjcElzZVdBZHFQd3JWenRBaTlxTE9LQk90b21seXhGMlhMT1VZNTNr?=
 =?utf-8?B?WkNvNmRRdmkzQWpnRWRKb09pZ2xqNnkvdndLc2ZneEFIWlBiSWxNaXNVQnNt?=
 =?utf-8?B?dXIvYjN6LzN3T2MwbFZrZDRzcFJhd01pRFlJNVJFNFNjOVdPUlc0OTBjZUNz?=
 =?utf-8?B?UklFbmxGcDJwUHBza0NBNmxDQ09OKzBZTFVvdk5IdlphbFEwcDB1MWpEOFhw?=
 =?utf-8?B?cnJIV1dKbjZhdldGcnUvN2lLV3lYS1M2RTlQbWpjekNRZnRXSTZxK09Ndmc3?=
 =?utf-8?B?eTY1d2xzUmYrclVLemlFRTRaVWozRlVOWWtuQUlWWWg2STRoZ0svNmo5OENV?=
 =?utf-8?B?elpUcmY5WG55aWg2Y1pDRndsajdzOVhmaGZSNlVSbFF6cG1ya245eklhazZ3?=
 =?utf-8?B?Z2tuby9keEhFSlYwSGNVeGd1Z2w5YzNuVm9mdmp5M0l1ZFl3TXA1ZHBsMHha?=
 =?utf-8?B?ZFk4MHd6ZnI4N0hKMzAxa3RMeENlNlRvNWRSQ2laQ0laZjBOeFQ0bDBQdGdn?=
 =?utf-8?B?aVpTbERFeTB4c2FNNG55MTRTS0JVTS9Bc0l2SlNmT0dCTTFpWElFVS82Z2tl?=
 =?utf-8?Q?urni9YSkEjLKVmYvSmQxEuZdiAe1iGC08fThcVf4v/6q2E?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?TmdwT0pVU2JPcXM3aW9yMkM0cWUxbi9nclFQNlJoMXpubytqS0dEVDd1ZWVH?=
 =?utf-8?B?UmpNdWdpOGt6MzlTZDhHaWhVNTRPL2p6R082dnpkbjJlQ29xOTIzU3BVVngr?=
 =?utf-8?B?VzZRZ2ZZd0tWMUNXcFAxRGt5NmZaaVV6SmV4OFVwNkphMk5hbFd4MXo3dng2?=
 =?utf-8?B?VEJmZ1BqeElVYXdmeGZZYk0vOExvR0dXTFdwaGV0S2pISEMwQVdvc2U2K1Ry?=
 =?utf-8?B?NG5hUjgzWVVEM0d2UFY1TmNoZzk2a01lUjBhZENoM1VSQXBRYmxoYmUyQ3pF?=
 =?utf-8?B?ZmRleis4V3prMC9zYUpKTFR3am1wY2dmSzVqNS8wQUdOQTNHUHdxcGt4RWJu?=
 =?utf-8?B?NDRGZkdNZ3JiNENiT2VKMXBTUE54VXpPTVJqbWt6cFhQdzJTNXlIem5ib3pB?=
 =?utf-8?B?MEV2Tmh5Z1BydmJmd0I1ZElGeEt3L2pBaENNY1o2N3VWVHR4QkRST3gvUHNz?=
 =?utf-8?B?N1JIZW4rTkRESWJTYVVCRkFGRWVpdThTZmZ4WDJKLytnNHFiZTNhV1hxVXBT?=
 =?utf-8?B?UHVTQ1l5NlgvL1hrc0JzVHpzSnIvY2kzcFFGNU43ZXhnUTkwWFZXVTU0TFRZ?=
 =?utf-8?B?YVpkNk5FL3podXN5MmRtTWFQekZTeEpXM0dSN01vcm9seEN2azNCdGU3ZDEx?=
 =?utf-8?B?bTd4dE85RVlCeWVOR2djVDhvNDdqcDZ3SVlpSkFCVVVmYnRFY0xJM3F5dE80?=
 =?utf-8?B?c1RlTEpRcmVwaXNwblJDZ3Q3cWd6c0FZc0sxR29WekZaQ3h0Q3NUemtpWmth?=
 =?utf-8?B?RDhITEpONU13ZCtsM0hZWGVNVnF6SU84Y3BpeFNuTXpzVzJkZDdHWVpjSlRW?=
 =?utf-8?B?OXJmS2hwYmF6bGE3a1BWQVVLbzV4am93aGhoUER2bEdpM3JybCszcU5sTnJp?=
 =?utf-8?B?c2UyMWpRWmxCYXJNV0g2ZnNoSVZUZmx2aXhYa1NDMHM5MGJiYUhXbXdCa3F3?=
 =?utf-8?B?TmFKRHd6WVpQNTZ4a0pDQ3VWaUttOWNHbGJaY0pYR3Axa2QrNFJaWWxZRWVp?=
 =?utf-8?B?RDEyTGxMQVB6QW13TGNRNVdzNU5ld3FjMGxjbTVVQlNpTWtlY3daTUNxUU5o?=
 =?utf-8?B?eHZGeWphSEZOa1IvZXVITVBva2syekc3SGNHNGNLc0VTbUs0ZWU1REVKdzla?=
 =?utf-8?B?YUk4Zm10VUlYZ1QyMWNObEpwSmg3aGYreWtQdTRUYmRJQkVONjQrUnFFRmFq?=
 =?utf-8?B?SjQ3bGhMam51eEFJL2kra0IwMEx6N0F1MC8yMGJXSk9rc1g1eWtKb1VoZGV3?=
 =?utf-8?B?cGY5V0dYZ3BYV1Y4VGdidUFwOVZ1dGJJYlRXc0NCOFhZaVhTbDFZbzg5NTEy?=
 =?utf-8?B?Ynhza1ZKOElucTNsd2JKS1I5bzVac1pZNTk2NXAzN1dzUzMyVnNnZkRMbWVM?=
 =?utf-8?B?UDFqd2Z3UTFvaGF5bGNIV21HZ1RzbXRra01tcTJXVzl5Uk1wTFljQ2Q3THJD?=
 =?utf-8?B?dEV6V3hJWmYyWXlLRGE2YXBUcVovc09CeGMySytFMm81b3FjR1lTaWRVTk1B?=
 =?utf-8?B?Z2JqS0VVZ2o3MGwwVVNsVGpRbHZuQmR6WVRzMHF3ek9QZXNHdzBrWGRvSUZo?=
 =?utf-8?B?TUsrWDhrV1RyYjl3MHN5RFdXbnJrRUtkV2pzb1dGdGdPYWZjWlg0L3dFbWpo?=
 =?utf-8?B?ZlpDSkJlMGhSdFNyaHJ3blJaQU5CUmFXYWNINFkwckxzTEhRek5oRUZuRDlu?=
 =?utf-8?B?OVplWHU3RGhwL0JaSWZpWVVCZHF4RlZpNUNzdDlEWjhGQ2g5Y29GMzBUU0RP?=
 =?utf-8?B?SUpaYWcxOHcyM2pGNmJ5bnZWaUNXZXpKL0NqSk5NVUs4cVozSzZheGxoWGFT?=
 =?utf-8?B?amFKaW9jSnJBNitGamoyYnU3dWdDTmMwV0x0Zk5QaEtaKzEvTXBHelRXNWpy?=
 =?utf-8?Q?sDKDqXHpkJu69?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <9D1A4D69BB1B504586D7996AF74393FE@EURP194.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 1e112c3d-e885-4173-d5c4-08df51815108
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 21:06:36.1022
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0P194MB2373

SGkgTWljaGFlbCwNCg0KSXMgYSB2MiBvZiB0aGlzIHN0aWxsIHBsYW5uZWQ/IEkgY291bGRuJ3Qg
ZmluZCBvbmUsIGFuZCB0aGUgYnVnIGlzIHN0aWxsIGluDQptYWlubGluZSAoY2hlY2tlZCAyMDI2
LTEyLTAxKS4NCg0KSSByZXByb2R1Y2VkIGJvdGggcGF0aHMgb24gYSBzdG9jayA3LjAga2VybmVs
IHdpdGggYSBmYWtlIE1EUzoNCi0gbm9uLXNwbGl0IChvcCBVUERBVEUsIG51bV9zcGxpdF9pbm9z
ID0gMHg4MDAwMDAwMCk6IGEgcGFnZSBmYXVsdCBpbg0KICBjZXBoX3VwZGF0ZV9zbmFwX3RyYWNl
KzB4YzQsIHdpdGggdGhlIGN1cnNvciBleGFjdGx5IDB4NDAwMDAwMDAwIGJlbG93DQogIHRoZSBt
ZXNzYWdlOw0KLSBzcGxpdCAobnVtX3NwbGl0X2lub3MgPSBOLCBudW1fc3BsaXRfcmVhbG1zID0g
LU4pOiB0aGUgb2Zmc2V0cyBjYW5jZWwsDQogIHRoZSBzaXplb2YoKnJpKSBjaGVjayBwYXNzZXMs
IGFuZCB0aGUgc3BsaXQgbG9vcCByZWFkcyBzcGxpdF9pbm9zW10NCiAgZm9yd2FyZCB1bnRpbCBp
dCBmYXVsdHMgKGNlcGhfaGFuZGxlX3NuYXArMHgyMWQpLg0KDQpUaGUgc2luZ2xlIGNoZWNrIFNs
YXZhIHN1Z2dlc3RlZCwgZG9uZSBiZWZvcmUgZWl0aGVyIGJyYW5jaCBtb3ZlcyBwLCBmaXhlcw0K
Ym90aC4gSW4gbXkgdmVyc2lvbiB0aGF0IGlzDQogIGNlcGhfZGVjb2RlX25lZWQoJnAsIGUsIHNp
emVfYWRkKGFycmF5X3NpemUobnVtX3NwbGl0X2lub3MsIHNpemVvZih1NjQpKSwNCiAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgYXJyYXlfc2l6ZShudW1fc3BsaXRfcmVhbG1zLCBz
aXplb2YodTY0KSkpLCBiYWQpOw0Kd2l0aCBib3RoIGNvdW50cyBhcyB1MzIuIEJvdGggdmFyaWFu
dHMgdGhlbiBlbmQgaW4gImNvcnJ1cHQgc25hcCBtZXNzYWdlDQpmcm9tIG1kczAiLg0KDQpJZiB5
b3UnZCByYXRoZXIgbm90IGNvbnRpbnVlIGl0LCBJJ20gaGFwcHkgdG8gc2VuZCBhIHYyIHRoYXQg
Y3JlZGl0cyB5b3UuDQoNCkRpc2Nsb3N1cmU6IHRoaXMgd2FzIGZvdW5kIGFuZCB0ZXN0ZWQgd2l0
aCBhbiBBSSBhc3Npc3RhbnQgKENsYXVkZSksDQpmb2xsb3dpbmcgRG9jdW1lbnRhdGlvbi9wcm9j
ZXNzL2NvZGluZy1hc3Npc3RhbnRzLnJzdC4gVGhlIHRlc3QgaGFybmVzc2VzDQphbmQgbWVhc3Vy
ZW1lbnRzIGFyZSBmcm9tIHJ1bnMgb24gbXkgb3duIGxhYiBtYWNoaW5lcywgd2hpY2ggSSBjaGVj
a2VkLg0KDQpKYW1lcyBTYXd5ZXINCg==
