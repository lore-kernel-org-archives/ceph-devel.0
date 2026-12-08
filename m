Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.158.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796752459;
	b=hgq21GeoNn89Fc4TcDebXoZ5QkqEH9halwjNoOWVPHZ2Fvgk+vz1DUtZKZ6pTAnJ5huZ
	 ZPJZSBTQYx9aoaDH+xCiyWeBm2h83+8ziOK4RGdlEKTzkOCDhhNQ4G7gGNjfSPiVR59kT
	 YOZpUQRxKv7i7Qffd0zF1IxstO1L3nuQQm+X0PXQVAR9l931xkATXhHeqf04PpLDHayqo
	 j0NMFLZCv+U/5SxEkGocuGMhwAlS5TC/Nvm1mx85ToxZt923xzwX0NPS96jwqrcd1Xyva
	 2QZICMmWnXYDpP7isP6ZRIZdPNLZXV3Mhnlc2lj9t67j1vcazBi9iS0QuK3pwARPEhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752459;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:CC:Thread-Topic:Thread-Index:Date:Message-ID:References:
	 In-Reply-To:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:msip_labels:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ld-processed:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:Subject:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:Content-Type;
	bh=Me+2+yboNqL+7hkMrsh8ol940AkySMQV43znVE8K8Gc=;
	b=vvizys1Ei5bU1cDIMT7CUqH1GuQAPM8b1/8O0EadUcRvtiKDtE6ztr8epVlyerYefoYm
	 K0H4yBGNE3prmeOLuKJ1nzAF75QooU0UITjCu7c1UxHR4vH9wJSXW/DgSN4yC17K17KzV
	 2OXixOEGMN1Xb4yFpOwT6GCdeS4YfaXNHsgFtil+iqx20ws4MGkXBGK9uV6QRNeINKfME
	 xDlWUd6eO8sfg4ZETmWC+8B8jrgUY16ebRSRoPmcGCOkGIn0Q8jaT8GGual7ljNIX2+U8
	 n6wXM4IOH1jVQnK12Btf5QC81QEoPyg+LGiKaZUNKgjNiKZJnhIoUpxh5h6IuxudP0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uk.ibm.com;
	spf=pass smtp.mailfrom=uk.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TezMxZEz;
	arc=fail smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B797606A32D;
	Tue,  8 Dec 2026 17:54:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B797606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uk.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uk.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TezMxZEz
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8HUQ6K187626;
	Tue, 8 Dec 2026 17:54:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=Me+2+y
	boNqL+7hkMrsh8ol940AkySMQV43znVE8K8Gc=; b=TezMxZEzxwxJKQs80q+jgW
	1XwgAUvUTV9wmNI1l6GKjeZaNUi4Q1TLVmm4ILhUiwZ4t6429uzrYKiL+4danL0D
	nn7kxYsH4ZT4zJoZepbjggURMTdf6C936NR4LGhmeJQg163OHAzqgUVAGZrf6ujH
	5fiobKyALq0k922RAWNS7NGpvNhS3EKcF4TgpMtBVDRPUsQo5eTzre10D6lPPNil
	pOvoO/l3evQ7XTd4dXqG97TKjNfkVmnfzBIThGb+gZtArfk+7q26uaMmJZKzYvLw
	1PXVykmCc0UyWK0eFfTFZgDLdQGZzNls6ZLPsZnh+nOG32jn8VYWjAb2HQM8Y0Yw
	==
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11013059.outbound.protection.outlook.com [40.93.196.59])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7mgr8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 17:53:59 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H2Ko+AUZaHmG/6BrSvvTdRmhKeiASyEG5qQEfqd4Xt4FrJEnx8ZSy41Q+N+0iVyjCzmvx6rwD+s3AwRLNa3PY1Ji31znWJXsrBsONvNVnSNr/c7S5WAVY802tMrP5e8TYnZvQat4zz9LEEl+lopM7qTvA9PetP5cSoj8wyvLGZNxpXXQbGlKwKclayMxDOGMY4xLKvJeOcmo2RUpBCSVSjtLosiqqXPdmJm4bIoiJfw/cRcNNp1UMEAZu+Nt6d8azaR9UqQ6UcMB02nfPBe3ziFIsfmExn3ggZfjnB95F0U9yHs+PkO7n10+jAeyv0vici4edeR+TsDShwfCDaUgdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H3FeqHreiub2AQy++AZr7Ardyw5lcj6bJFbVYvrqbHY=;
 b=tIGiFHjxZ9H+XzV3LV0D+M1VNoweeTQZK+X0xcWVjTMAlszeh3U/3Bw10dfIGdyftTyHXE2V8tLVgHyuiI8EhfVeHcJjqDQ38uyehSHxclQnfaiD1rPyMdgRIbOR4nQCE/CXbmmky5cYn9TVPj5uQO8B4IYhwhMdhBqdvlTXHYO0ds6XHUpaFEN3A0tvPsX9MdYYkfeo9AzZpByFl9U0lvj4+cpbA685wDT1GH0bVAHNBs9CNZWSfRreosIZkirvBkLZH+ajy6DhOc9wtAGgQpi/A5tmbhzJNIVpnM4JO7hGjvyzrm3p88vV1vE3rw9UwhlKe7r3aQfDDY8GVHrp+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=uk.ibm.com; dmarc=pass action=none header.from=uk.ibm.com;
 dkim=pass header.d=uk.ibm.com; arc=none
Received: from MN0PR15MB5348.namprd15.prod.outlook.com (2603:10b6:208:373::21)
 by DS0PR15MB698571.namprd15.prod.outlook.com (2603:10b6:8:42a::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 17:53:55 +0000
Received: from MN0PR15MB5348.namprd15.prod.outlook.com
 ([fe80::17a8:9348:a0d4:f28b]) by MN0PR15MB5348.namprd15.prod.outlook.com
 ([fe80::17a8:9348:a0d4:f28b%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:53:55 +0000
From: Alexander Ainscow <AAINSCOW@uk.ibm.com>
To: zhuyiming <zhuyiming@kuaishou.com>
CC: "ademaria@cloudflare.com" <ademaria@cloudflare.com>,
        Alex Markuze
	<amarkuze@redhat.com>,
        "carges@cloudflare.com" <carges@cloudflare.com>,
        "ceph-devel@vger.kernel.org" <ceph-devel@vger.kernel.org>,
        "idryomov@gmail.com" <idryomov@gmail.com>,
        "jlayton@kernel.org"
	<jlayton@kernel.org>,
        "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>,
        "mchangir@redhat.com" <mchangir@redhat.com>,
        "slava@dubeyko.com" <slava@dubeyko.com>,
        "stable@vger.kernel.org"
	<stable@vger.kernel.org>,
        "xiubo.li@clyso.com" <xiubo.li@clyso.com>
Thread-Topic: [EXTERNAL] Re: [PATCH 5/8] libceph: don't receive a reply that
 was revoked as it was handed over
Thread-Index: AQHdhu95213iQBRlBU+20sP+kKHnWLdTZ6J8
Date: Tue, 8 Dec 2026 17:53:55 +0000
Message-ID:
 <MN0PR15MB534851D9ABFF2FFC3C48598BEC562@MN0PR15MB5348.namprd15.prod.outlook.com>
References: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com>
 <20261207-b4-libceph-revoke-fixes-v1-5-9afe8acaf610@uk.ibm.com>
 <20261208083615.2325217-1-zhuyiming@kuaishou.com>
In-Reply-To: <20261208083615.2325217-1-zhuyiming@kuaishou.com>
Accept-Language: en-GB, en-US
Content-Language: en-GB
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=uk.ibm.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN0PR15MB5348:EE_|DS0PR15MB698571:EE_
x-ms-office365-filtering-correlation-id: af31e20c-fa9a-4cab-7bec-08df55543a36
x-ld-processed: fcf67057-50c9-4ad4-98f3-ffca64add9e9,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|11063799006|4143699003|5023799004|22082099003|18002099003|3023799007|10067099003|56012099006|261021123027099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261022075727099003|261009223027099003|261102123227099003|261028144727099003|38070700021;
x-microsoft-antispam-message-info:
 I9f0coeJ0cem7jlDKSk9C9w9Z+rvk2LwEn117GJ24wMEC9+Ym3B/+/kaE88LZzQvxXwjesblU4uFsj2369RL57nJkeFMY09F4TvXtp9zfb0aqLH2kJTH4klb6Ob3jwm8xwyi4B6xVr3AGqjLh7BBguJ5KA50kifJi/fVQd/HkiJS+b9caNZYH+Dw0ZTMs2MV/uQXSP4fOUYcV5y1ktspsJgafPFEQXsK6MeFXvpQ8FjQGkQ5obEE4VflJA4flRwKSd1rydY4KJECcx1cZiK2H2785tE1YM7hjkLzJ2vj8gq4F6rxd/lHFjByZ0KCv+hEfEEGSCwsUxArngmJ1pkDPuvMCHTlqoejF3CjA8x8JgTdnmblbAQTL2DySEbhEKq20zCE64Ps0cPGU8Xr3YXoVhdFCopqyi71XYBKqLNe7ZBwlmde15PDVJpXF9jM+FprTP2cjaWmWMc2bA5HEBPymKl8TzvcLMMI5cph7qvrDR9WGRavxIQRo2fQiarXSU/tTEDh901gKulBNEkkoGVkxGykSaZhLwHsutrMVoKzElfu9QyXndEFqGtBbsAMyjSvDGDHCKZffShO1jgIgWu1Y5CWWBEEJ2iNDa4l0pNwnITyEtiQjsZ2V51ly5VBo5dmnPHZzE7ZTtKILNbrS0oXk764eGp+22feZXz3wtLdiiX+g/WnEcDKwdX8+Sur3ppY+ewySv8PhLuq9hroYKItN8jgB3sKjawWhD2VCIYimvg=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN0PR15MB5348.namprd15.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(5023799004)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261021123027099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022075727099003)(261009223027099003)(261102123227099003)(261028144727099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?lvUhLTVVczKd34IvPBGqSkDRm/uDiZv91VzxIAEfADMZ4iQvLOZl49T+Qx?=
 =?iso-8859-1?Q?z98a3ytqxUsuVIQ030Nc5xHzMNJFwO3i1RCARJSlD1afwiQ9CzGx43BO3h?=
 =?iso-8859-1?Q?Oze5QQi2QfY5kSMM9n2V3iSfOiq1hSPdmGUucchLHbLDGJFR1X/Xe0D4RG?=
 =?iso-8859-1?Q?8uyzPM/RmlrFAZngI3NhBzTyjj4eYO/FdI28zMuIMMdn5+tgPIkuSC3ab2?=
 =?iso-8859-1?Q?JN5VrqU3AS8BbyLvMYKLG/lJYbe1o3eqeW3MQnd67jd9gXejzZthouqQCN?=
 =?iso-8859-1?Q?dhXhIG443z7IdUV6LhlazP6V1Q0WF0XwhTJ6OZya5aodCeXmDbqW6fF0ru?=
 =?iso-8859-1?Q?v3VPwYTZvkhiD+TIIUGPeaAN26YFhMlo2bA2QbyGKrGu/IXprotWicvtbo?=
 =?iso-8859-1?Q?6b8Kg/HBrRkl0Ilx2D1EXKcKh9YteLSXApjxcY08kgk4YqKbfH/zAFcQep?=
 =?iso-8859-1?Q?FgBT2Mbut5ntZcZ1ZzmDOTzfHI4swjqw+kMRWC8c60nwu6J4K7X/Mf5tEk?=
 =?iso-8859-1?Q?64gA3rSQVnww05jMMtrHh8qo0BnuPj+eIc85dSPRMv6tldLSeEYYz9w3ij?=
 =?iso-8859-1?Q?AKOx0Qbq74J6MJEV1t9ZhcZsKQ4kdZLhiHQj2b7FInDrkBKyxOMGkdGAh2?=
 =?iso-8859-1?Q?ke4qBiY/e/BenTiWUHrNa51M502OEhZkoLBDh2483jJLBTHpRevkIKvoOz?=
 =?iso-8859-1?Q?gRlySm6IhGR/5vQF6ATFbsSX/6qgjEXQ2+60FoNw4/jsrX5oqi/0yhnrLV?=
 =?iso-8859-1?Q?sCNFGH3Y0tkqFKJuOp+WYqBoUifWmv32u5hqQVClyjabqWD19pPHwYQt8n?=
 =?iso-8859-1?Q?nuoV056KLb1xWz4V4u8tXklU2kSjvrHJka1iX/a2aUpC0VuW16ROGjzCBg?=
 =?iso-8859-1?Q?IcM6s95sd43b1oGfSsT1IdaVyo0TkLAMLWvpwAP+vHDkJsVxaplK7RX05x?=
 =?iso-8859-1?Q?5TnsEzELKEPf+tLJqpOTkBvmCke7/69l0WMpCjeJ+qVN+RUFw3RBfuBsnn?=
 =?iso-8859-1?Q?lpWT2q+ulOioPQFQKI2oJwwksN/LDoNmzt1bAm9+NcHD4Xu6VK/0psKEjH?=
 =?iso-8859-1?Q?iJ9HXrZlav04MPES2WNyg8m7BQhilDEEHCY+Rn+qish26FRXjHQIHWcDLg?=
 =?iso-8859-1?Q?ldkibGzwzhgUk78GlGxqbpI5lLvHi5bqw3A6J4A503qVqMGnrleIVWVyaO?=
 =?iso-8859-1?Q?iJ1YohZCrpsyvPRWyzaePI8wzlJb2akiDOp3pqEL7KF++RKuJmHhnsHQV/?=
 =?iso-8859-1?Q?lc7/xq6awHc0yWk+Ky6IH5GWh9uy9NBHIqeauviCtjiwpwtC/bgJ0zcx0M?=
 =?iso-8859-1?Q?QwPVsd4OUCn5eBJ8vF+eNlQqaLyhgmH31oj28COlmYKu3vbGzuOkEdAUzE?=
 =?iso-8859-1?Q?kGUGuwp7aMBArNTDNfiHqh1GGLrnXfrWkc3u8Qinz9HFVqS83sqydSo2Me?=
 =?iso-8859-1?Q?zgfYFysy6UcHEp8pRQrZsnJyOBApSG1GAyucw6h4qA00bNao3gOdBugJ+E?=
 =?iso-8859-1?Q?/FCa/1RF8u9s6TPAArnXtzuYBXvza+ATgo2AkEQrkNA9DBDzVDPsFa7sPo?=
 =?iso-8859-1?Q?ynz9h0wY/AxZl7emVEbrtLw8xk0+lTqMgXpqsEOAMirKpBy5ZdYhXBKYjG?=
 =?iso-8859-1?Q?0BvVQXNpgLr54Vta+asEYJrAQTmHpxNSwd7xXVd/YDbN5PIwYgPmr7haSh?=
 =?iso-8859-1?Q?1TwoOCMPqk4zLgy/q7Ca2Cpfo3ApZIJ7QwIHJfsb6euNxeCXVlsN6W2zMp?=
 =?iso-8859-1?Q?Oc+rubDVn2979vbAqvVJ8lT1rC99YGK7OevMMO/Fs1l7v5?=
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
	ixCztj+2IusFZ3kPwYeVNb7mVt0P8bAZ6wRssDzvVZSmmRf9N7+SgX3AqkiLi9h5pj5HqaV4d9j+KOT1sZK4aGXAxpNwJ4/xVzskpJmNfiBnLniRKKh8TgZmgvfZTzP4yrkqsiEI14zrSIhMA2ir+ukyA9YA08WBkzYds0jyN95J9LBURMaLDLT3EsifLL9NI+CmFEhGTBAZ6uX5fXpK/kajNwcR+HEdHqI8NC+ZItO6v34sURpEo3w4sjKTBeZ0sbxaaxg3WHkIf3sWYh8J+MkeSiLfgs6oIiZBfF9LOm7XBxOWxIpjCm5HsamFFZeJzq2KPJfQkMvL+YzLKmPoYg==
X-OriginatorOrg: uk.ibm.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN0PR15MB5348.namprd15.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: af31e20c-fa9a-4cab-7bec-08df55543a36
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 17:53:55.1542
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: fcf67057-50c9-4ad4-98f3-ffca64add9e9
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: EFwNZiJxBe1oa0YM6O53I1pCLp7vCIAk8Q/xLHkfsL5v+4rX6ys8W8dqceLC9eZJYpnwPO35FYs8FAGzcQqEgw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR15MB698571
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MiBTYWx0ZWRfX+B+vuaOqs+OI
 EcaEfAG9YISwrs0+su1Y3pGEDCHw2ApCfFeVYeeicJGp7TcIlRBjoFoIuq6K7f1HQn2hJYPMmEA
 DBEuEdPN8cisPWoHAHq7+zbbeR8nuDxY/TBuKuMJxFqzlw1LvhsYai+hr72SBF48WDcxECfRjIU
 SKWJPB/WEqvf8fexHHMXce4mXpFIF/eonD54vfgcFQ+c/rdL41Al0Kz98JNWjqXn6diyHK7mV4y
 iBDlygGRPetW7aDXGRG3qFB3hdRXtXFMcWBQK+0dcDYL9MJso4ft5MY7dcqaa8E2l86JclFok4o
 HRgRruWdO46gnlWiA1RWPjJEcIIZgGRkCCRIN7ebrYgDh3vTu5puvGZmvXBW9uVSNa298hzZsJt
 OPjwoEcC7+rFcGGO3RZ0j7BSLpMHcX1irory/qQ3bReq4Nprfe7OKhq4/HA27pUO/dpYGVeh8ra
 BnB3ySv8wiQUDt0KDqg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MiBTYWx0ZWRfX3r6j0qUJSNRD
 c0D8k1Eppp0wUN9MdqCITluqG/90HZM3ImwOVyzZHJoLsNDLO8zc1SJ1UMV+ePzwqAy0HdrJoaB
 9Vb5J8Qe3HcDXTRx1X2pNopcXHjMu4M=
X-Proofpoint-GUID: 7FoYSsf08nJLE2XaddJ4JgGUFerR33qR
X-Proofpoint-ORIG-GUID: 3_a56-tFFlA3AOGGhL5NkeHkO2Me3uMK
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b184437 cx=c_pps
 a=wUEmejkcrq5hT7YoMv924g==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=Ge4pxA4D_km8hu1S:21 a=xqWC_Br6kY4A:10
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=d5z0G2qTkVJcAZeFXFYA:9
 a=wPNLvfGTeEIA:10
Subject: RE: [PATCH 5/8] libceph: don't receive a reply that was revoked as it
 was handed over
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_02,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1011 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080062
Content-Type: text/plain; charset="iso-8859-1"

Hi Yiming,

> Storing the handover state on struct ceph_msg looks racy if an OSDMap
> update moves the request from osdA to osdB and reuses the same
> req->r_reply (m):

You're right, thanks for catching it.  The reply message goes with the
request from one session to the next, so state kept in the message is
shared by two connections that each hold only their own mutex.  I
reproduced both of your cases with a test that moves the request
inside the window:

 - osdA still up: osdA's connection takes the message up after osdB's
   has, or after the request has completed.
 - osdA's connection closed by the map update: its -EAGAIN path clears
   osdB's hand-over.

With a delay added in the window, a KASAN build reading from a real
cluster while the primary affinities change also hits the osdA-up
case: osdA's connection goes on to receive into the message, and KASAN
reports a use-after-free in __ceph_msg_data_cursor_init().

> Could we track the pending handover and its withdrawal on struct
> ceph_connection instead (e.g. a pending pointer + withdrawn flag,
> cleared in ceph_con_reset_protocol())?

Yes.  I've reworked patch 5 that way for v2: ceph_msg_hand_over() notes
the message in the connection, ceph_msg_revoke_incoming() marks it
withdrawn there, and ceph_con_in_msg_alloc() checks and clears only its
own connection's state.  A connection that finds its hand-over
withdrawn, or that is no longer open, drops its reference and touches
nothing else.  The alloc_msg() signature is unchanged.  With that the
tests above pass, and the run against the real cluster is clean.

I'll send v2 shortly, with your Suggested-by on patch 5.

Thanks,
Alex

Unless otherwise stated above:

IBM United Kingdom Limited
Registered in England and Wales with number 741598
Registered office: Building C, IBM Hursley Office, Hursley Park Road, Winch=
ester, Hampshire SO21 2JN
