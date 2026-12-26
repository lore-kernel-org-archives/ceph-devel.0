Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798275667;
	b=pmW4UX6s5hodL8dN9Ll30D8E67Jt2aTXczP8pzWrj2DKNtNoNmBewzacDVz7XNn+LfWi
	 EPG/0Lw9UZYngMM8QCruTI7cgtfhu3ay6xDKSReerpfnqdZ5rNQPeViR0VGa6rMw807/O
	 PeGkrPbbHUJ2CKMQDjFnRcr6fQqYDSldc2EGz81LMWaz+cXEqZUFlxLFrPvjAZswHvzT+
	 nrB+cwdUrRKp+6n7Bg8KfaRLPtIswrgZQ7SIk1zWYjZaK8DICxfRMlgT8oNxElofX/e1x
	 cOSEUOqDh0OhKVcFktPs9wF1VXOt1/vyJl053k+mw2u1eGlq+XUZH6/BiomiCOCMLTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798275667;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=/NBipwce3fx9lGa9S7CvupPVqqPbts9fULMkzkMzrJ4=;
	b=va0I94j2s00J27tS+NYJA7FadB4HnHKLqJU6eIFDoWBdRNF89pVTnJoADx5k22DhlsL+
	 EKLz7InxKyqmw56o1E0zaBkcF+p1B6sNCzXhwTf+asTbOwh1R1Zqr+lfnrSoCxVRQwOu6
	 CqnGxadOINAafKjUfqMPUH2fGRDW2BhbCfWDRbWBcs6kC2HnCte5A9PpKv+a2ZiWEQkGq
	 5LqM7mo1J5l2fO4dy8PKG2CkYobjLWtyuASiZv6ul6xgtbVrlTcg7WO6bpOil3Npa+4oU
	 qyLnsCCRoT/RRC1bUGQgJ8srGccOmh17yIpg70i089lAZgrHibPyTT0+oeH/z1YwAzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=S+oA9aA2;
	arc=none smtp.remote-ip=212.227.17.12
Received: from mout.web.de (mout.web.de [212.227.17.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C31A2606A31A
	for <ceph-devel@vger.kernel.org>; Sat, 26 Dec 2026 09:01:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C31A2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=S+oA9aA2
DKIM2-Signature:  i=1; m=1; t=1798275664;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGNlcGgtZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==;
 d=web.de;
 s=s29768273:rsa-sha256:X6A3HifaSqHwZPv/obZDNo4EeDTz
   lRncDBJ6XuLcvIN5Sg3w7QK956M3eAP0ruAnKHFQ9SafhPL98PX72KsE7Wb9OYQfqIv4PPh82sx
   AlyuqYPmb8PoThDK6EkWqg/x8rXcuSoYgh1WaP+TXCnLxEqY2SLjyQ7RGqQoUdm8n0Ir9x4D7Oa
   ekRxLSLRpDTO4FsCnK4jHjw2JW+XvS/BXdtgX0s7O7xB7uAzS1xPsQ2GmhdXfEQZc9RhRfFp26H
   RV346zx4QPESmFZbIS8JIglCWof1zLI18ziHsXu69NXGZfJgSCB8blhujc2/uwxrefUAi+DWX+9
   kDfBQEzqZPM87g==;
Message-Instance:  m=1;
 h=sha256:
   oR0AIBZujthbiwOdJRVxFglHkNEgkt/6oBiYjyYR67c=:
   /NBipwce3fx9lGa9S7CvupPVqqPbts9fULMkzkMzrJ4=,
  sha512:
   6JRczgEFCEuZPijO6GMrkOhVx2vNB2+JWrGMxKNWH7fjCll6tpy4VQrKOF9S3F46hjzoVpYbsNeIcM2owtRr/A==:
   gHv0gnuyjD0Ii1Pg0Hg+0JZdHweovNSKKELE0QEK2cGLxbSDP3zZgf+rwkX4Yn/7VMn1dGW5IrhGRR5e5nlkKA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798275661; x=1798880461; i=markus.elfring@web.de;
	bh=/NBipwce3fx9lGa9S7CvupPVqqPbts9fULMkzkMzrJ4=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=S+oA9aA2tomDKE7W3dpQ2lFlY3ojlyXzFgCpJfH+XIvztlMWH44K5hg0f+2FawKl
	 zwhm89vUprwiFY0H4cxLCQT+8GwG+/EQMsU/+EUQ9UHhNKY9slT62RtKOyoMcmp9R
	 nxMn/bFawf3Hz+hkm8k50cQeXeyugoTwK0YAUo6xwSh0hsEiUFtzaOsXh9g8+xNYR
	 heCpSrCr20X/3Fx6+IExODZ7WRpPyWx+aY6P2h5IBcJII3CcaFqJZKKlOGmjncDTe
	 oChK4oFLG7H913YkwK1AdpmLFjbVOHC8mBJLxhkUXebhNSjYreFRJPUJs0vBv0Dzm
	 Q/q1i21l4B3wOb7foQ==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb106
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MlL9z-1y47DV49NN-00kVXs; Sat, 26
 Dec 2026 10:01:01 +0100
Message-ID: <1a3a1125-60fe-48c3-ac69-cb22506bf455@web.de>
Date: Sat, 26 Dec 2026 10:00:51 +0100
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [6/11] cachefiles: record on disk that the backing file got a
 hole
To: Xiubo Li <xiubo.li@clyso.com>, ceph-devel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, netfs@lists.linux.dev,
 Christian Brauner <brauner@kernel.org>, David Howells <dhowells@redhat.com>,
 Paulo Alcantara <pc@manguebit.org>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org
References: <20261225-cachefiles-state-v1-6-583240f65562@clyso.com>
 <473962f2-2ce4-4fc2-9487-55206e9d8edc@web.de>
 <69879eb5-ab69-407f-a128-a84eea71c4d8@clyso.com>
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <69879eb5-ab69-407f-a128-a84eea71c4d8@clyso.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: base64
X-Provags-ID: V03:K1:c05T3+c9PLohEpmZpg0Vxfn5hgYKmNg1Uu11obU5Ao8rrZ18rdC
 pHuWeaBJ2XTrpjOVqjRD3/8q75oq9qk7dtHmQA1D9k8ECW9KVxaAeZzasXhcoJNc3BoRDte
 3WoV/YOmrZ5NleJkRQNZJiBhNjZTHCNe3yPTlXEVeCtLxC/q2FbE8qz8kcJ8H1QNmTa62QU
 z66VIe7IxW1WD5VbYtOsg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:Kx4TFxLESYY=;HBLN8e25jCWp4+rBQ1zutF9VuaI
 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
Pw0KPj4gaHR0cHM6Ly9lbGl4aXIuYm9vdGxpbi5jb20vbGludXgvdjcuNC9zb3VyY2UvaW5jbHVk
ZS9saW51eC9tdXRleC5oI0wyNTMNCj4+DQo+IA0KPiBJJ2TCoHJhdGhlcsKga2VlcMKgaXTCoGFz
wqBpdMKgaXMuwqDCoGNhY2hlZmlsZXNfcHJlcGFyZV90b193cml0ZSgpwqBoYXPCoGHCoHNpbmds
ZQ0KPiBleGl0LMKgc2/CoHRoZXJlwqBpc8Kgbm/CoHVubG9ja8KgcGF0aMKgdGhhdMKgYcKgZ3Vh
cmTCoHdvdWxkwqBzYXZlLMKgYW5kwqB0aGUNCj4gbWVtYWxsb2Nfbm9mc19zYXZlKCkvbWVtYWxs
b2Nfbm9mc19yZXN0b3JlKCnCoHBhaXLCoGFyb3VuZMKgdGhlwqBtdXRleMKgc3RheXMNCj4gb3Bl
bi1jb2RlZMKgZWl0aGVywqB3YXkuwqDCoGZzL2NhY2hlZmlsZXPCoGFuZMKgZnMvbmV0ZnPCoGRv
bid0wqB1c2XCoGd1YXJkKCnCoG9yDQo+IHNjb3BlZF9ndWFyZCgpwqBhbnl3aGVyZcKgdG9kYXks
wqBhbmTCoHRoZcKgb3RoZXLCoGZvdXLCoHVzZXJzwqBvZsKgc2l6ZV9sb2NrDQo+IHRha2XCoGl0
wqB3aXRowqBtdXRleF9sb2NrKCkvbXV0ZXhfdW5sb2NrKCk7wqBhwqBmaXjCoHRoYXTCoGlzwqBt
ZWFudMKgZm9ywqBzdGFibGUNCj4gc2hvdWxkbid0wqBiZcKgdGhlwqBwbGFjZcKgdG/CoHN0YXJ0
wqBhwqBkaWZmZXJlbnTCoHN0eWxlLg0KDQpJIGhvcGUgdGhhdCBkZXZlbG9wbWVudCBpbnRlcmVz
dHMgY2FuIGdyb3cgYWxzbyBmb3IgZnVydGhlciBhcHBsaWNhdGlvbnMNCm9mIHNjb3BlLWJhc2Vk
IHJlc291cmNlIG1hbmFnZW1lbnQuDQoNClJlZ2FyZHMsDQpNYXJrdXMNCg==
