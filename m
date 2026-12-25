Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798169442;
	b=XUkV4TPJeC0ZXb86Ri1kGdORFSs2POxyS2VSX6I8xeLD0Fw14Q4tAiHIDk9ITTh/hVpN
	 q8Cl1HmrCTasjRNgNikLFs060wLegiMIccgWNR22AhIW/foSwIuDO4sjo+Cl1fZYWxJN0
	 HpbvhlKeRN/ebcd+kY+/11h08LZkFIdMy39r5iobkm1Uwl6HA9tcxr6PJD/X3GqP3MZh9
	 PeAFyuvHGAQFqI2Dq67DFCEysEFuHyWuPDSaPPaWZ29T2FjzGnoMCt7lBBcG+Ca5Sgcgv
	 TaRT+GhdUp4VHWcNyIMugy6t53nsgeQLK2EzO6M6BPdkJWlIuQ6YwK57vHYWPkN+++Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798169442;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-FangMail-Miltered:X-FangMail-Envelope:X-FangMail-Bounce-Flag:
	 X-FangMail-Outinfo:X-CLEAN:Message-Id:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=N6Mp1onPOxMsc8eW+N5Xh+N8/Fxy41dRhYyWLa6v2lU=;
	b=y08cBvlmw4ZRHbUHwcfATtrMa3rKFjO/46hqxKUs/oawlldagFDvvsS46gQ79yMVRNbd
	 IW99agpB/ZH9/SgImlz8x1uuJShQrQN1qQoNwSZ2AibbbRC4t8cJCK4JcxXI6y2FLJNkB
	 MG4/Ej7TgHB5xhIfhj+NAU+UtClNPiSHhqwpsbLtbX1j8kNUAxUNbUhQbAlSDQZCeBfxk
	 oRuLnAq5MTm6OOkhhGPGnumarry1acHGmGwUsGIzF43+kx9H0/beSi9ZW0DtZUwR1H5pd
	 mSuiJ4KBatLC9HrWVngl3pJT3+MSX6PUE7nMg4jGQaXZ7ubZzBf+haieRkrtN4h03bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43202606A31F;
	Fri, 25 Dec 2026 03:30:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43202606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from ldzh.. (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak@isoftstone.com)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jwWTR1w00z22V3;
	Fri, 25 Dec 2026 11:30:35 +0800 (CST)
From: Daolong Zhang <dlzhangak@isoftstone.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Daolong Zhang <dlzhangak@isoftstone.com>
Subject: [PATCH v2 0/2] ceph: preserve writeback errors in ceph_fsync()
Date: Fri, 25 Dec 2026 11:30:32 +0800
X-Mailer: git-send-email 2.48.1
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
X-SOURCE-IP: 221.226.109.28 unknown Fri, 25 Dec 2026 11:30:35 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B2DE35B.001 by FangMail milter!
X-FangMail-Envelope: 1798169435/4jwWTR1w00z22V3/6B2DE35B.001/221.226.109.28/[221.226.109.28]/ldzh../<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1798169435.6B2DE35B.001
X-FangMail-Outinfo: 1798169435/6B2DE35B.001/4jwWTR1w00z22V3/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1798169435.6B2DE35B.001.4jwWTR1w00z22V3@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2DE35B.001/4jwWTR1w00z22V3

This v2 series fixes two places in ceph_fsync() where an already-consumed
writeback error returned by file_write_and_wait_range() can be overwritten:

1. Patch 1/2 (unchanged from v1): prevents ceph_wait_on_async_create()
   from unconditionally overwriting 'ret' (Fixes: 891f3f5a6a06).
2. Patch 2/2 (new in v2, per Xiubo Li's review): prevents a cap-flush
   error such as -ERESTARTSYS from overwriting an existing writeback
   error in 'ret' (Fixes: f4b97866223b).

Changes in v2:
- Split into a 2-patch series and added Patch 2/2 with its own Fixes: tag
  to fix the -ERESTARTSYS overwrite bug pointed out by Xiubo Li.

Daolong Zhang (2):
  ceph: do not clobber writeback error in ceph_fsync()
  ceph: preserve writeback error on cap flush error in ceph_fsync()

 fs/ceph/caps.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

-- 
2.48.1

