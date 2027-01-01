Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.158.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798826542;
	b=jZoq1S7bt1LVCBmhQ8tuiDowH56C7dWXba4CZ0YBgwmt8xA68oD5zHeHMx5uhj2rAv+U
	 VhhsTmQbfLEK0/zkC4KCQXL/xhsFZ5jF9Q+7427GIunT3CAYDUIjGUBEmO3o1xDrmLnuw
	 WEekljDp+xAtjQ7I9Vsq6aeP+QUD00MhbCbVkL0JG1HM7ZulRwFf6/egl9q9KWAz1EnTJ
	 SZegSkvInWFcA6ubPSAMBmruvRQgPOKN72UWVKbaNxUwaPTE+1U0tPjIVcRuzWzwGzDtH
	 sJsIMK3Sj2k1VpFeS3ofukYQV1fvgM5XwoXpeyAguYVm8F8j+h4fUXP7gVhEtwwjMAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798826542;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:References:
	 In-Reply-To:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:msip_labels:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Transfer-Encoding:
	 MIME-Version:X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:Content-Type;
	bh=cuYwghC59WeZ9q8uLrHxHXn0RWiTV38A2066b6NPQW8=;
	b=yBHJoEn2BRTiIpVy4JnmNEMJBFforIE3513knyS5zGwDrrXX6G276FhH4dBHmIcVO825
	 F6Ww1pBzVEwvh5bd06CzAlPwBtAa7Ap35ei2tu9HOALTWLQBNIVoeUzMzOwu6h32gnxXA
	 Mz7ta+UE6PXYttdqccjD6wAELGM20y69pILZPLn2JjT3i1ZCTx/soE6KCctEMeS8rH9L9
	 2FvFHRy9jtcCdfhSBLmwbC40/JnYFL9HmI10io0yoYDdBx3jfjzNHGQAa8SlKCuxymXvW
	 oHjZpwKA7Uab9NLKuSTaZ5U61HPIiMzXmzx+PJlUmcmg5+AU+mWzyDXmn15y09Sb92g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uk.ibm.com;
	spf=pass smtp.mailfrom=uk.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=C4ExQQyB;
	arc=fail smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A49C606A31F
	for <ceph-devel@vger.kernel.org>; Fri,  1 Jan 2027 18:02:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A49C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uk.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uk.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=C4ExQQyB
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 701F0JEq4179353;
	Fri, 1 Jan 2027 18:02:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=cuYwgh
	C59WeZ9q8uLrHxHXn0RWiTV38A2066b6NPQW8=; b=C4ExQQyBROARhHccaGvH88
	Sd6aHYEndY9vw0Ec8up+uL3sj/4v2Pnb/72jpgkn+mb0o3PS+ZfVbdXV/bKG7qJk
	O9oN9bfd/M9Ht7WuazHkcdr3blXUa/b8NveozOgeGd5EgZilHvtyyJLPkYsr2ODX
	8xFzHYurx6EGJPxkqsjPV74nBsxCw7Qu6dX89//Seb/G8X3mVXx3b6BpFauBJ+CJ
	H0uthyPdWWVN7J7MzV7I3qaXd7uzqIQ5o997WsfO9tzhZJxQv8yWmoRAKH1pfAAq
	GAWatOLUVY36ex8/4LXOb5hKGnpHtwPJRaAHnczOVLwPgkwIsQD4HV0qdp5Aus/w
	==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011002.outbound.protection.outlook.com [52.101.57.2])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt57v5ham-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 01 Jan 2027 18:02:19 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aqDWhcf5ADzl54il4lloksdnDMDVA6oz5dPbwA40ecDR85Guoq+BgAbS3ur77IGwC7x8Nbky5YBE9Lb/gOSH++sL5bFgei4UQGu1FE54lMnC5MBgI3yYJxeYqrC/zjrrocyOdWqn0ei5CCUhjPwmZzJx8puL28wADPN9h7fahRM0vwMLBEeIxq1YTzZvU4iJ6X3s/u92vFYsXLKoGh2ZhHon/TBp2gzVOme1RN8UHl1JpncfhdWEY3kjRBiLEBLRaBvd5VWm8aag1B/EwdWQMdNHAy2abklOi8UnBF2EIrvfAPkUG5NdTk1ibeDDZjUfELjoAXCCcn/rCc5o+iOEYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dLIttIYEpBHLj6eS5KODSCPo0YWdx6GppibKRKO+y/0=;
 b=axlE3jwQVf6X84m84HsSuCZjOK+mjrj2uQwuwUXdG0NSPU7oXZ9I9I2/AIKLtgPpumx6onL5hjR49Ij2bG4IYYbjzrAfCBoC+Gb4l74cRDsuVwz8m70r317/AdDlB/U2ig/oaWc3v9btyW6xicIOz3DOk3YQxt2oBa4V5nNeEUaOrmJsIJ6sugxIpjeDX7sjERTRNEWuZGKrJakBN8vabWtPt0V7UV8lB8KKkaq+kyg1xnghkkPk2SyUjgw57fOJCT+6U7ijSl7frdQ9qSvewaGFpFhsFMhuP8Ywmpe1cCqHeliCNXKmeMAnLVf6A1f0CA1Zm95f1q3J7MTsH8psVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=uk.ibm.com; dmarc=pass action=none header.from=uk.ibm.com;
 dkim=pass header.d=uk.ibm.com; arc=none
Received: from MN0PR15MB5348.namprd15.prod.outlook.com (2603:10b6:208:373::21)
 by DS4PPFFAB2B5BD7.namprd15.prod.outlook.com (2603:10b6:f:fc00::9d5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Fri, 1 Jan 2027
 18:02:15 +0000
Received: from MN0PR15MB5348.namprd15.prod.outlook.com
 ([fe80::17a8:9348:a0d4:f28b]) by MN0PR15MB5348.namprd15.prod.outlook.com
 ([fe80::17a8:9348:a0d4:f28b%3]) with mapi id 15.21.0779.010; Fri, 1 Jan 2027
 18:02:15 +0000
From: Alexander Ainscow <AAINSCOW@uk.ibm.com>
To: James Sawyer <jamessawyer@outlook.com>, Xiubo Li <xiubo.li@clyso.com>,
        Ilya Dryomov <idryomov@gmail.com>
CC: "ceph-devel@vger.kernel.org" <ceph-devel@vger.kernel.org>
Subject: Re: [PATCH v2 8/8] libceph: don't reset the sparse read state on a
 keepalive timeout
Thread-Topic: [PATCH v2 8/8] libceph: don't reset the sparse read state on a
 keepalive timeout
Thread-Index: AQHdmdrqQYuuZUzFNkiV2Na5jn50+Ld5AEPR
Date: Fri, 1 Jan 2027 18:02:15 +0000
Message-ID:
 <MN0PR15MB534869FA7C220366B03F00E8EC2EA@MN0PR15MB5348.namprd15.prod.outlook.com>
References: <20261209-b4-libceph-revoke-fixes-v2-8-6708829b13db@uk.ibm.com>
 <DU4P194MB297126FA8EC44C4724EFE25BA72EA@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
In-Reply-To:
 <DU4P194MB297126FA8EC44C4724EFE25BA72EA@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
Accept-Language: en-GB, en-US
Content-Language: en-GB
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=uk.ibm.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN0PR15MB5348:EE_|DS4PPFFAB2B5BD7:EE_
x-ms-office365-filtering-correlation-id: aab99c48-466f-4fea-24a4-08df68315e35
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|366016|261223233116899003|376014|22082099003|18002099003|38070700021|10067099003|261022105027099003|261021121427099003|261026121527099003|261028144727099003|261026140227099003|261102123227099003|261009223027099003|4143699003|11063799006|5023799004|56012099006;
x-microsoft-antispam-message-info:
 WFbrZDxTq/Gc2Jl+oOfYyuVg32VHOzqlQGm7d4gNL/FjklxQBOeliRXaLAK6D/71pYM1dU2hJMjdxSo+t7yTbXp4lgSlFinXMEEVS88LW2PKjYe5ToqQpRSABtMQtirQc+tecYpD9rXJ7qCUN5KzOGRpa3u4vBNtuR3es8ZJNUUAiJn2aWsoZ7+8WcCOwQlkDx39p8vAL/hdi+26P9Qd2bUbQzqstGsxj6PMQ+1eiqwA3E0J6A7WsFwMldDaB/1Boh4i5yY+94Pb8+yuJ3aa2wdGpxYQHbxJ77IBTNDjmRZjoBqK6HdDO5YchrFIerAVF1k5vsXKUBFf5HQ3Ez2flqhWNTYTB80G4hxwEgrKIGb4pfanFPlnoTfwqHjQK6ED5Fqsm2mYkM70Ra81EAFckATqthtFrIpPMdbwNvs8o0ZKMTPlE4AKlk2s692V2pznqGYad8cq67sSIKqqQlNkwLJwiunCUbbEFyRkvQ6BW9t8Lwdty3oKYjBL/GXJYWa/G7sOCGLMcNWWzySiFVJOMfl+va5phkQ66B0E99s4igQ295HYXhNcc+YX8uaZqCtUok5ohs0w0g5GM6r7WmE1LvLwjIHz2CleQvQIboWlqzgkRSF/lBs0zmS5zgXNj+W/qFvQHbe9sr7CiMg/VpnDnG0guyTlOo6umm3bJYuVj20RR37Sn82MCGczBeXtpwUdkafwMZ3zSqG+2DsOl18kMkpeWEn2H2erCkTclHS0cYw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN0PR15MB5348.namprd15.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(261223233116899003)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261022105027099003)(261021121427099003)(261026121527099003)(261028144727099003)(261026140227099003)(261102123227099003)(261009223027099003)(4143699003)(11063799006)(5023799004)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?3k7BUlKBRDVDh3JZPkTq0hcamC27FvPc0s7TNc74hcFH4TFqVqCoVrtc/u?=
 =?iso-8859-1?Q?MgJz9Pq7vWG3vymzgljhyMV83l9gaeDXsJn4C/VaaszYjbUrlH5PpWneIq?=
 =?iso-8859-1?Q?vt2TZCybsLp6K5yvIZ3SYg1gyquIdRis1tjs0ZEZFPc9XoLm11UqCClLoU?=
 =?iso-8859-1?Q?Ws9tcMgxu+EwJER2p1/+21lBFzDElVC5ZPVThcgwLgqUW1ZjE36utvrWZD?=
 =?iso-8859-1?Q?GCw55hqI41CIlhG/PIGazvXrizMryRBZMz5phPg09KbNeXTopyHeXTX+Ba?=
 =?iso-8859-1?Q?cO+z4o1RcMmhd61PsZroXWQ/WVfYkSzFcU52WeOEulJldvLLl4VArNxhUK?=
 =?iso-8859-1?Q?yWs7U22ImDzaBNpGqB5U9uu9nCLNF8L14ngtT4rYURhTc1g5hEnmiudBzh?=
 =?iso-8859-1?Q?zR8sCyd+Xkog0RWJsblX2gzQqscySwuoIL0LDDlrjF81zFmwrfzKo21Mnn?=
 =?iso-8859-1?Q?wihYq35TS5cUDO9jhJbAb6IFFq07XdzxNTARKTX+FPxhFMis6+BBGDV9GX?=
 =?iso-8859-1?Q?SkJhfmLpUs/2pR8Nf0wFl8/AIDu+O9pSeChmJ4DF1aVYdctzhpQ9TpeE5n?=
 =?iso-8859-1?Q?Enzhg1bS9cCZXsI/R6EcZONnzCGiGiFu4IrDJQL7qA3ZEtHSsMJlDvgCx8?=
 =?iso-8859-1?Q?h+vsXsuVT2d0krfEBJ7RmuJGhO6C+aJaQsNvP/trYfvcIocmhqfHZqMbjn?=
 =?iso-8859-1?Q?AXgzuMoU3ZxKM+N8Ro2c7fgoJD6h4uw8zkUBACN4UlCjIjsI3WcBNsZOpn?=
 =?iso-8859-1?Q?BIWqxkVPBS/BWdU1WW5JcoISmAIh1Xvp/uQmNyh9k3JSpwqlanc0gCBAnA?=
 =?iso-8859-1?Q?axKu11JcvbHx8JbEVhh62Sy4G+gxdcQnLDlvni2ACr1E3ErIXKeR58NIN1?=
 =?iso-8859-1?Q?jUIkyU0ajGDOhiy6t8Rp7SBFOVpUvxC42uAJm63dTS0roHJfMJsMpGM3bG?=
 =?iso-8859-1?Q?TXZqFzI374YmDgqjaYOhQo6VBsK5FP9Uo/BhNbTySKsso8EMWVXL0IDuQI?=
 =?iso-8859-1?Q?hU7iiVRLuAifu9dr8cl5zYNNAs3IpDZxXVoiBn+Ucvs163FI0igva4sNJO?=
 =?iso-8859-1?Q?eMQjU227UrkeBdNaHOmF3JA6mMaxp6wwqSjLitCEyb0o5y5SlZoLjc+6RH?=
 =?iso-8859-1?Q?ZyV01gONMfVtts8Km8msHnz9tBOQ9x4IIS4qzcXTS/TWV6WDv3clncyMb6?=
 =?iso-8859-1?Q?OKqu6dDiwhszLMr0g+7sxsmE8ikwxRyAak78LgxrH6tcsdgMukQTOcF2Bl?=
 =?iso-8859-1?Q?qlwoRD6d90jcu5/i/cTxtLwVk7+GP+pHSOeq8G9HF7J3mtu+TXCtBZ2PfD?=
 =?iso-8859-1?Q?zofK9JlG4RdYRXCwd4tyKvnl9DgfA6Z6nk1ktnMsgWhlIfXoZ/r7b9Skst?=
 =?iso-8859-1?Q?VJy+AcdizwYwjf+yB8z8gDI/VrFYe8MYu6EtcRHKQaAWPnphSHo7yQgQMB?=
 =?iso-8859-1?Q?QM0ppeCzkMiVaC1FG2VIUVFI3GtC2NbWDqCZrfE7i0gSV3zgDevkTbzqLD?=
 =?iso-8859-1?Q?Vgl7duDAbqqFwPLSqjf89riM8CrwRnI6kaszgTtMQO8DpOsqxxR8O+d8m6?=
 =?iso-8859-1?Q?5FWVt5a23EQoF3FwoL8/fZhrxzXxZMa1jh7Ph/CvNAMb2HuAYJ4wanAPtX?=
 =?iso-8859-1?Q?X5wBABZwjAmcAdjsJuNo6zZk8Stp2gOmt7/6NUAJ6Tuv0qaO42a/2VdwVS?=
 =?iso-8859-1?Q?dYxN7ZtRUADSivDlfv6MYWEnJ2IZQy7H0HpKqxBd/Lg57WbZroLqHgL3e5?=
 =?iso-8859-1?Q?/ik2kx/Wz+l33sEva7zzi+dU2dWgZAAMeYaY8B1Yh0SWnq?=
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	eEnUf2cpRkDeB0qhyVL9CjQqLkpdzlmSbI1UCCVS3UCVPfHQBdEI+G/btapyzpXW2cbv4V81vTTSy+awJmmstoACjFloC9gVJOLD2UcQ2px1MFqd43sb78z67of866rRuNKbh7qxF95gvS6zBCaAVrAMu+Yuldf9QBMOMX6hwOSPnvLfynlidJhnRTn2a8bTJmIh7PtyPuJ0N6G/RvR61LCAKzlH3dQoBVWoPsAqaY2waGsIEZb+yzrf78u0iC5lSQV5svrY2Bb6DazwxuNnQZsKSCcAgw0UQnviNyJ5siSYsZpN48M93vx/Qp5r3dFtLf2DZtBmtJ0nd91HJQmpqQ==
X-OriginatorOrg: uk.ibm.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN0PR15MB5348.namprd15.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aab99c48-466f-4fea-24a4-08df68315e35
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Jan 2027 18:02:15.2795
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: fcf67057-50c9-4ad4-98f3-ffca64add9e9
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: PwWOaKDXD7BZlf9UzVRH+FtPOHYsL8PTOsxrUqHnRplrzAN+DtHcI00Tp6qBaBpscsnmMyItEoensS6KJKuEUA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPFFAB2B5BD7
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: 9fEiWSZpjRMEYsnQXxWEAa6QniNJo9NI
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA3MSBTYWx0ZWRfXwUJ/98dtcSt1
 6dJTZ9uK8O8zX0dQ/4e/84YnClDJZUIM/y+rWUVq61wfqY/9zU/GSE1ktgT5WeWwPnebcCLONO8
 aR9bJCan2u973dtfQIdkkbTf6KO5sbg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA3MSBTYWx0ZWRfX2GZVZIXUvUbX
 0oSJl2PeVO0bsD733pyY5dwaZnpz+NqL7Hj3pINErgdHHo1or8iko95tzRjZP897elK9YQOLgxR
 +3CrtiA8FCke4QiO0s4jk73zieTyofqIGhtMVzCjTkaQ/OcVZyioth+29+WMCR3Xi9daKj1Tp4K
 n4/2Bobq7W+1SisRTH6xjELNp07yMroEfEt2Q4gRHwe3c6gfeowL9T14lrRsjA2gtmz1FByCizc
 TrNBM8VD+CGZtc4JbHUoEd8uLcWRCBDijWEblen5cyCcLIuQHaoZurUY5fPoBLlwe4oKUrFkl+j
 n+1K9vMJT94LikPNCI0ROA96iIorblAeZsaO1XVD8efKmgKsDuEY5Sm+Om6hq2SDsKnZW26mHbh
 trLjXnGKY3gpdBtlCjF4hucePHY5miqcBZDbpWu9zttoFQHCjkAct6S5xYQEU8ZhD/ITM3vJZ/T
 u52Irau5lFdc+rze4Ww==
X-Authority-Analysis: v=2.4 cv=bvTZl0ai c=1 sm=1 tr=0 ts=6b37ea2c cx=c_pps
 a=OG2go9lluqTXThMTGVaEpw==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10
 a=YY_-XKmoFe4A:10 a=6gVrcd9FczAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=UqCG9HQmAAAA:8
 a=m4ctf-qRAAAA:8 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8 a=H-uXmBXtjU39DTopwpIA:9
 a=wPNLvfGTeEIA:10 a=j2jfHXP1PwAwKcBWPe_Y:22 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-GUID: msAQ0aqbCwARzMuXpy8eJSPcGUmgh8et
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 impostorscore=0
 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701010071
Content-Type: text/plain; charset="iso-8859-1"

Hi James,

Thanks. 9d813c0e303e was the hash in the testing branch when I wrote the pa=
tch, and the branch has been rebased since.

Xiubo/Ilya,=A0

Please can we squash these two commits together?=A0

Thanks,
Alex


________________________________________
From: James Sawyer <jamessawyer@outlook.com>
Sent: 01 January 2027 10:28
To: Xiubo Li <xiubo.li@clyso.com>; Alexander Ainscow <AAINSCOW@uk.ibm.com>
Cc: ceph-devel@vger.kernel.org <ceph-devel@vger.kernel.org>
Subject: [EXTERNAL] Re: [PATCH v2 8/8] libceph: don't reset the sparse read=
 state on a keepalive timeout
=A0
Hi Xiubo, hi Alex,

In the ceph-client testing branch (5f079b892c31), the commit

=A0 fdffea37f850 ("libceph: don't reset the sparse read state on a keepaliv=
e timeout")

refers to 9d813c0e303e, in the commit message and in the Fixes: tag. That
hash is not in the branch. The same change is there as

=A0 a51a49e62235 ("libceph: reset OSD session when keepalive2 acks stop arr=
iving")

so the Fixes: tag will not resolve once the branch is merged, if the hashes
stay as they are now.

I compared only the hashes and the diffs, and have not tested anything.
I found this with the help of an AI assistant (Claude).

Thanks,
James

Unless otherwise stated above:

IBM United Kingdom Limited
Registered in England and Wales with number 741598
Registered office: Building C, IBM Hursley Office, Hursley Park Road, Winch=
ester, Hampshire SO21 2JN
