Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798609500;
	b=Bc4Pu6IyAXZwv18jX1VBSjeORkBDQ9Cs8BWtupWOv5906MdDJ+XbgmiHK6Hbg4KxmH/A
	 xEg1KS6GjPiwLSahUt3EjVhtfy992OoElW7BAo5aKcNZbE2Ig4puiQIMju++zlqIT4z2L
	 kah2i5bhCKrLIKT/XluyKx/CUaEV7XNNf1uwqRQ5XT7v9OgWW0WUojxzGgvkCKMAms38c
	 fUh+1Yo396Nupc8kdX52h2G05xxxVZ1XFxM/kgIgNdIig0PfTAnGmDstG3CVTOqYXWO3c
	 bnjD/onj3m6fOwp+1UiKGShHF8fEA4mSIXBnD29trJnvupq0S3v6oafqEZWysurTOiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798609500;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-FangMail-Miltered:X-FangMail-Envelope:
	 X-FangMail-Bounce-Flag:X-FangMail-Outinfo:X-CLEAN:Message-Id:
	 X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=/JIP8RH1HSpME2IK7PHp/HyW8F4njzLgjYwcCSKpAn4=;
	b=LtD22r25TPg3WvdueaEjdXblVLplfZp0w88YPMig4dcFVccfUSAdE/baSfsq6vcWMnCM
	 B+LldhIAiJZz2gwBagGk4I0RROEhwpuzCaV8uMdrAg4bWujiNlUk/qasYkVFwwxoguxxk
	 A6eYV/iXS5l6rfnTlVHiJ3F4u4dzw1i1BOYQVoutxQPs6C49Ex99b0kRoQLWFwV3TrvB8
	 vpyMXoEAJClrdKptPyx2hiFuSQbruHDRVeZN4obilTSKj02x2BxqYeRdwQ90TQdLk4Ecy
	 wxs45MWNSwlpcEP024lkkN3VQGMFL37FfWSORrx0ZoezRyrZUGpvXzAkFdH9nFXA6Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BAE9606A31F;
	Wed, 30 Dec 2026 05:44:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BAE9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from ldzh.. (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak@isoftstone.com)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jzfD60yGFz4jdp;
	Wed, 30 Dec 2026 13:44:54 +0800 (CST)
From: Daolong Zhang <dlzhangak@isoftstone.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	Peng Yong <ppyy@pubyun.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Daolong Zhang <dlzhangak@isoftstone.com>
Subject: Re: [PATCH v3] ceph: re-pick stale writeback context after concurrent truncate or snapshot
Date: Wed, 30 Dec 2026 13:44:53 +0800
X-Mailer: git-send-email 2.48.1
In-Reply-To: <1798425651.6B31CC2F.011.4jyLDc0G3Bz22rr@fangwg01>
References: <1798425651.6B31CC2F.011.4jyLDc0G3Bz22rr@fangwg01>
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
X-SOURCE-IP: 221.226.109.28 unknown Wed, 30 Dec 2026 13:44:54 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B349A55.003 by FangMail milter!
X-FangMail-Envelope: 1798609494/4jzfD60yGFz4jdp/6B349A55.003/221.226.109.28/[221.226.109.28]/ldzh../<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1798609494.6B349A55.003
X-FangMail-Outinfo: 1798609494/6B349A55.003/4jzfD60yGFz4jdp/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1798609494.6B349A55.003.4jzfD60yGFz4jdp@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B349A55.003/4jzfD60yGFz4jdp

Hi Xiubo,

Thanks for the thorough testing and for providing the incremental fix!

All three catches make complete sense:
1. Using i_truncate_done_{size,seq} in get_oldest_context() while
   capsnap->writing is true avoids picking up 0 before
   __ceph_finish_cap_snap() runs.
2. Copying i_truncate_done_{size,seq} in __ceph_finish_cap_snap()
   confirms and resolves Peng Yong's question (4) cleanly since those
   fields are writeback-only.
3. Reading i_size before the stale check with smp_rmb() closes the
   snapshot + truncate 4K hole window.

I have folded all three into v4 (sent separately in this thread).

Thanks,
Daolong
