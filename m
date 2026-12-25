Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798210928;
	b=FQ4hFLpuOTLPoT2KWDBy/k0JQxJaa7a9RY3qzm0CEXPqIV2a0YmQGdW66dzmKKS447EZ
	 UWch8azmFBW3aJo1fzJ3kPCYI+CixfSU3ziL7fhSIXhv9p848+fnn634DtU2guDuRasHh
	 +OsGB+2pYKDhgbE1Fsmgr0BvF0Yutr3x9O/nNmzgb4i10aDx90n4jaZgnX0hGRSB0rXPM
	 7bGjbO+pS3ISX2VEgvuz2nTHRtVCa/7SzIBBW9pL+XbwaBAvwLlBYPWPgj//wz793PEfR
	 oRzZ3NcyQwnwviGrBtde0W0rWzdy4MStebFpysJ0+VE/UQdqtUZkyDdBfLASAHm2W9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798210928;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=/68LQWfqLrfOm2ssdBMsskcdFEZVPRa7lR6tx6CqZ08=;
	b=ymjUXeCptOXEz0cRkRnS+K7HPm74Ua1/gB1lDNxCC9MtRnG+4ZLksJvX//erR+W0py7R
	 8JyrtwaRsuyO1a6z59UdmzIEOyi7hdXM7ZbIBx7OFHHkDyd9v8HAd7+vaN7AydGFCOU54
	 CXNEkdXua/0EzdC8WVrAC8NEKcLK4GBu0k3zKWBvaTQdPy0bBqHmfqNjkY+lNmR7IPfcI
	 KzFJxAxGMvAmlyKMAhjQL5aDkBL7EVU2zS4SSIrNyzhx4S3hIk6U3o73gKPLzK1q6n5ad
	 EpjcWGC+3jnziEGyWaAs2x6y569mTxsFJMMXn0TICrpQK8XpT+qS0jgx2+dyNsTscow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=p4doUY1g;
	arc=none smtp.remote-ip=212.227.17.11
Received: from mout.web.de (mout.web.de [212.227.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DEBA606A31A
	for <ceph-devel@vger.kernel.org>; Fri, 25 Dec 2026 15:02:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DEBA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=p4doUY1g
DKIM2-Signature:  i=1; m=1; t=1798210925;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGNlcGgtZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==;
 d=web.de;
 s=s29768273:rsa-sha256:JeXEzINr3wXeIIV9yTmEWWBAw6bk
   eGiOlpA2nCfkWAM1eL8lTWd9PEa7kbxtI1BP0TsNr5ESfABM4J2PaoM1I4+SKemiCmvP8OYno/V
   p/aWYQhKyM0nmt2QQBUCMibBCxYq/LNfMJ8Zd3XRs7ISCGCbZjETyiyczvXEsmxVjmmWKrmZgHd
   WwjHXt0OjBA6+d6gpq5nQ8erHxQ0E0mu7qhibSdALLcBSL1tsYFhBGluyjJSWQXwS/9zvbnAfFY
   P2tJDQy/HEzASTIqvhxBjCsQenSPfn7tcAQV6gwmeGqrU6ws+5ulfTsaSjUA01QW2U6BVZVMKUN
   bh2LKpKHi7Dr5w==;
Message-Instance:  m=1;
 h=sha256:
   s8wL3znxgKolFGlxIoXI70JmCmR0aqcBL6/nYSRBSkQ=:
   wR/mvXq9ndJtKnECDX/NzKgitOK8emZDTNp3xejrLbs=,
  sha512:
   rAGla/SqPaUpEgqm6gwrG+SJ62RKGatiqxqvvQ9CvcNHByaGVu7cGQNwSIVV8L4re/8XMvoXz4CUCUHO3qUzMQ==:
   xo4QhAZbsQVJ9wlOnlDLvAaO1jVaPdB0G2tlOuqnAHKKTZox1YEu03Ky3hwqZ6fe6Qhvs9qmD5RQamEkRQkrkg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798210908; x=1798815708; i=markus.elfring@web.de;
	bh=/68LQWfqLrfOm2ssdBMsskcdFEZVPRa7lR6tx6CqZ08=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=p4doUY1gGD6Qm/EG7jFFkA8QQJ56lz61wK/pO1z7BuMO9l3c2ZZATwRF6w8RfMvz
	 RgAg0e/MOzmxYE7nflkOb3V+7/3aN1lkePvYXB6qKR7u6QgBVCYqznlpP+LvM+QgF
	 GkiBE1qX2PHJtJ6Tbfe3qIUL9uE6shF7cxsqa5FzSyv0YNeQJB4fKrF8FvL1ZhPCd
	 WqUtSW2xI+FEyZR45MUmxtIkMEpYxHN4fXBwrgMsr0BR03cYZWARRJwbTLgaMOTBf
	 BFhsSWE5lcXmxK1gC/IV2qZhBI0Y/hSx48cqxzzlh+QCtgv4FTB6LP0WCctYaGIxc
	 wMPyNcXM2yaPgxIoLQ==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MgzeZ-1yHZ4g3WXt-00ao8i; Fri, 25
 Dec 2026 16:01:47 +0100
Message-ID: <64119745-8718-4cbf-892b-346a4de317a9@web.de>
Date: Fri, 25 Dec 2026 16:01:46 +0100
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
To: Xiubo Li <xiubo.li@clyso.com>, ceph-devel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, netfs@lists.linux.dev,
 Christian Brauner <brauner@kernel.org>, David Howells <dhowells@redhat.com>,
 Paulo Alcantara <pc@manguebit.org>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org
References: <20261225-cachefiles-state-v1-0-583240f65562@clyso.com>
Subject: Re: [PATCH 00/11] cachefiles, fscache, netfs: fix wrong data read
 back from the cache
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261225-cachefiles-state-v1-0-583240f65562@clyso.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:EcyKczHGQKR+0P8xiz3R4Wv4vAvr8bpFlvu4G/lI1DXJJm3ZVbQ
 A2G0g3fcDHocJ0XPTbjEhNL/NzhzGOpEUMeBGngrudJKRaB/rl484GeOc1F9HVOCwswUkUs
 9rbKohxWID0qVPl3nQjzZkUym2eRoYDZs4ipoNNZppeM9ihePQ45hGxWTnGD59XJAX3ROIW
 NjwOxRs6X5zTQZnAGMc4Q==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:HpEmhonGdTk=;YdBIOro9ZYX2R4udO48pAu7yjM2
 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

=E2=80=A6
> ---
> Xiubo Li (11):
=E2=80=A6
>       cachefiles: fix the accounting of parallel copies of read data
>       fscache: mark an object dirty that is opened for writing during lo=
okup
>       cachefiles: record on disk that the backing file got a hole
>       fscache: report that a write to the cache failed for lack of memor=
y
>       netfs: read from the server if the cache can't be queried
=E2=80=A6

How do you think about to sort (and group) desired adjustments by subsyste=
m specifications?

Regards,
Markus
