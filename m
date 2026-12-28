Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798425652;
	b=RNbrq7fuClGcx1AVPwCABbsA9qj5zIlPM3TFdzZZXOMsLjUB2bQQSw0lsu2nznGhXuhC
	 dugnKjOx4FXyj/Pw9/hrWAiAbslNu60hosdXTICr6+DAOtZoez9Kxql1pQURNE91MlRsK
	 tWvIE8DutE1mfteQO7sQsItegLR3TZb2rDl7235Tuv/eUUNiOOA9qpurlUgSJ9bQUYq2l
	 cyms8ljm/Bw+X7u7McHJf6tOm/GBBrBc3QRt8dahOG9CjKHkwOIUuLHrNeUf05RMKm5d2
	 4iZQSVY6RMNJ9kwqANhlxxhU35lvd0K9gdYZeZ6rGD+j4xfJFxuT+2f8FagJsMHJNGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798425652;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-FangMail-Miltered:X-FangMail-Envelope:
	 X-FangMail-Bounce-Flag:X-FangMail-Outinfo:X-CLEAN:Message-Id:
	 X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=bRFS+Hm0+3IFk52kO+Y6SR2tpGIIemv3k7q33J1GCCk=;
	b=kutPsqHHkjZLc1M75r0CFP2usWZiyCfzLhDDyeQGcidPDhdn38fhVJ+aGycWLm8VKMsu
	 p46S4bfUp4Y8WqBY7k0+P0gzrcrgtg2hJzgSY6tAaEbi1qSWdf/q3o7qpMNxmrB4OMqp2
	 Sko15xkCBlQbz0x2VYRa8zCIWJh9ZmmLIyHUCG2cDNvcucOnJuOrjYkh9RcdRlgM1BOQ8
	 IFaWEz5FozJd2zwQRYW7DpCJ2tFT66qNJLd3FOd1si5k1mHXy2cZ0QwTH891E3KDpLXL5
	 TO/79tfqwLjzWfFOFkmbbQ3BLaJCzUFaY7yoaIaUKzd8C3JJ0qMqj5qhfE4aKrOrZAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40738606A31F;
	Mon, 28 Dec 2026 02:40:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40738606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from ldzh.. (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak@isoftstone.com)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jyLDb1yvZz4DtY;
	Mon, 28 Dec 2026 10:40:47 +0800 (CST)
From: Daolong Zhang <dlzhangak@isoftstone.com>
To: Xiubo Li <xiubo.li@clyso.com>,
	Peng Yong <ppyy@pubyun.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Daolong Zhang <dlzhangak@isoftstone.com>
Subject: Re: [PATCH v2] ceph: refresh stale truncate_seq during writeback after concurrent truncate
Date: Mon, 28 Dec 2026 10:40:46 +0800
X-Mailer: git-send-email 2.48.1
In-Reply-To: <9337ec69-6dea-41c1-9a0d-13749c3e3c77@clyso.com>
References: <9337ec69-6dea-41c1-9a0d-13749c3e3c77@clyso.com>
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TLS: YES
X-ENVELOPE-SENDER: dlzhangak@isoftstone.com
X-SOURCE-IP: 221.226.109.28 unknown Mon, 28 Dec 2026 10:40:47 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B31CC2F.002 by FangMail milter!
X-FangMail-Envelope: 1798425647/4jyLDb1yvZz4DtY/6B31CC2F.002/221.226.109.28/[221.226.109.28]/ldzh../<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1798425647.6B31CC2F.002
X-FangMail-Outinfo: 1798425647/6B31CC2F.002/4jyLDb1yvZz4DtY/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1798425647.6B31CC2F.002.4jyLDb1yvZz4DtY@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B31CC2F.002/4jyLDb1yvZz4DtY

Hi Xiubo and Peng Yong,

Thank you both for the thorough review and testing!

Xiubo, catching both the snapshot-takeover corruption and the remote
shrink+extend resurrection while i_truncate_pending is set saved us from
a serious regression. Peng Yong, thanks as well for spotting the stacked
truncates case, cyclic should_loop preservation, ranged head->capsnap
transition, and WB_SYNC_ALL re-tagging edge cases.

I have incorporated all of these into v3 (sent separately in this
thread):
- Track i_truncate_done_seq / i_truncate_done_size in ceph_inode_info
  (synced in ceph_fill_file_size() when !i_truncate_pending and advanced
  in __ceph_do_pending_vmtruncate() once truncate_pagecache() completes
  with seq/size unchanged) and use them in get_oldest_context() for
  head_snapc.
- Re-pick the writeback context via goto retry on stale i_head_snapc or
  i_truncate_done_seq before the EOF checks, which also fixes the
  pre-existing snapshot tail-loss case (documented in the commit
  message).
- Preserve should_loop on cyclic stale retry, skip redundant
  tag_pages_for_writeback() when continuing on the same head_snapc, and
  reset the range to cover the whole cap_snap on head->capsnap
  takeover.
- Added Fixes: fc2744aa12da and Cc: stable@vger.kernel.org.

I verified the v3 logic on a live Ceph cluster (6.8 backport):
- Original ftruncate + buffered append hole reproducer: 30/30 passed.
- 64 MiB concurrent snapshot + mid-file truncate stress test (no test
  hook): 8/25 corrupted on v2 -> 0/25 corrupted on v3.
- 12 MiB dirty concurrent snapshot + truncate(2M) tail-loss test: 50/50
  passed.

Regarding Peng Yong's question (4) on __ceph_finish_cap_snap() copying
ci->i_truncate_seq / ci->i_truncate_size while i_truncate_pending is
true: I left fs/ceph/snap.c untouched in v3 so we don't change cap_snap
semantics without first confirming whether the MDS/cap protocol allows
that ordering. If you think cap_snap should also use
i_truncate_done_{seq,size} (or be tested on the two-mount setup), I'd be
happy to follow up in a separate patch.

Thanks,
Daolong
