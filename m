Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798420289;
	b=BtUrXsQh5aTKLFrEZ7E9rj8pYDYlkYqO+wdogSaw99Ysjmt1tP4KfSa1duL6eZ6E5Gwf
	 Bo37n7DpO7iyUvxlqSEyoagg41nHq/1XqzpzpWcFXFKwQhPekm9ImMhgzn3Bw1yiTSggf
	 2oJpE+d1094rShfwRYIDjjUp+HPqeJmY181/J6lie5lNV0swITm3uyBydKi9bl/k+3+RF
	 k0Vf9FeSdd7rPYeYhBG9YHXGWViZK99aUefIDnaO5o5JAQz6KwSFqRtizrmryxI9/azCJ
	 RfY9Dx+kywMekwbNwIyEJS9+19lYOvNIunNuoHFJEzluJ9mBhCSv+5gH1eUvA6EIEZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798420289;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-FangMail-Miltered:X-FangMail-Envelope:
	 X-FangMail-Bounce-Flag:X-FangMail-Outinfo:X-CLEAN:Message-Id:
	 X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=wtHsviIapJnWZX/omuvt/ZRpTvT564nC0MxbixP9g9U=;
	b=ITIrkQqs0bj/eFg+qLbKPTxS6lfDum1DpODLLLAEhR2cfiI+U3Ef7hAQzB9x2UNmTrXn
	 PN2FVCr2MorpuI4tBPECKtHpI5/FTqgqOqIE3awHOq96MWyazcIDb0m+lq856zad9grdC
	 awDJoCPxl0LeFf7DXe4aN1KDCqXBbzliGEE4OA4In6NqH0Okm3lWlsQE2Y+/cuzwTa+2w
	 oUdQSlBBrCFsc4J3JjMzMw5ukqK5evCFhsU4RzgZTRM4MApPGbR1WrWV0mN7Lvyx3vOa7
	 a55yADEhh0KIlkl+9PnLHX+acEn3iBpx3rctywZTGd9UmkFw587SHC/RMbM9ogXyiMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F7D2606A31F;
	Mon, 28 Dec 2026 01:11:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F7D2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from ldzh.. (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak@isoftstone.com)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jyJFT49W1zc68;
	Mon, 28 Dec 2026 09:11:25 +0800 (CST)
From: Daolong Zhang <dlzhangak@isoftstone.com>
To: Xiubo Li <xiubo.li@clyso.com>,
	Peng Yong <ppyy@pubyun.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Daolong Zhang <dlzhangak@isoftstone.com>
Subject: Re: [PATCH] ceph: drop failed writeback folios and report wb errors on close()
Date: Mon, 28 Dec 2026 09:11:25 +0800
X-Mailer: git-send-email 2.48.1
In-Reply-To: <20261224072036.3448433-1-dlzhangak@isoftstone.com>
References: <20261224072036.3448433-1-dlzhangak@isoftstone.com>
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
X-SOURCE-IP: 221.226.109.28 unknown Mon, 28 Dec 2026 09:11:25 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B31B73D.004 by FangMail milter!
X-FangMail-Envelope: 1798420285/4jyJFT49W1zc68/6B31B73D.004/221.226.109.28/[221.226.109.28]/ldzh../<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1798420285.6B31B73D.004
X-FangMail-Outinfo: 1798420285/6B31B73D.004/4jyJFT49W1zc68/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1798420285.6B31B73D.004.4jyJFT49W1zc68@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B31B73D.004/4jyJFT49W1zc68

Hi Xiubo, Peng Yong,

Thank you both for the thorough testing and review!

1. Dropping ceph_flush() (.flush):

I agree with dropping the .flush change completely.  As you both pointed
out, calling filemap_check_wb_err() without setting ERRSEQ_SEEN poisons
subsequent unrelated open()+close() sequences forever, while setting
ERRSEQ_SEEN inside .flush can consume undelivered writeback errors on
VFS paths that discard .flush's return value (close_files(), do_dup2(),
do_close_on_exec()).  With ceph_fsync() properly preserving writeback
errors, sticking to the standard Linux VFS contract of reporting
writeback errors via fsync() is the right approach.

2. Keeping RAM folios intact on writeback error (aligning with iomap):

Xiubo's reference to commit e9c3a8e820ed ("iomap: don't invalidate
folios after writeback errors") is very convincing.  Dropping RAM folios
on writeback failure unexpectedly reverts MAP_SHARED contents and breaks
recovery-by-redirty semantics, and even skipping folio_mapped() still
leaves inconsistent behavior for pages mapped or redirtied afterward.
So I agree we should NOT drop RAM page cache folios on writeback errors
and instead keep CephFS consistent with iomap/ext4/other Linux
filesystems.

3. Invalidating local FS-Cache (-o fsc) on writeback failure:

Unlike RAM page cache, local fscache is populated before the OSD reply
arrives and can keep serving unwritten data persistently even across
close()/open() and page cache eviction.  If you agree, I can drop this
patch and instead send a small, focused standalone patch (rebased on
latest ceph-client/testing) that calls ceph_fscache_invalidate(inode,
false) on writeback failure in writepages_finish() and
write_folio_nounlock().

Best regards,
Daolong
