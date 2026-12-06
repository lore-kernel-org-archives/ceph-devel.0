Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590555;
	b=MRPpEfojib2WyvHg6h9S+rz/hmdmEvauJk4NlxstGBUnft7VJowckAurS6/kj7HULoi8
	 w9TIT8JveiyY5fesmdE30HbP/u8R8tfP+leT6YJEhmX9zSI8TPRdf4kk6e+yp2FaFyj0g
	 iE17gEUpejRqNZDB5uIJtXO3FfTmDW6T9KEZY/RN8Awc5rNzO/3kGpmlqbkv5ZxKlwQxd
	 hQjq5/BT2ImwzYowyuevz1mdzhbuiFXLIXMFHB4Nm78P4OHEuWXO0AMUf/oCMxlQOtZwu
	 /FhS9ySwEmkLSr5EwAZAXX59lA80tF4MfiL/9tTta69NrJuSR90S0WmoJy3A+RVfv3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oZE8HRLek69ZSnBzMDabpW/dHkQUbCae7++Ef01OyBs=;
	b=TwuHtXDVOHrWCdXU4mEqmNskiQKScVpr7Rt55mk7IQusQcOKTvAfiHc8jj7WqZGT9Glk
	 aw8SjxbKt86jyd1c7jChMLMI/tFOdYmFzCt9TAACZuvoelBlJT8nR8k20nIrE0nB5JXtx
	 MWmr3WGUVAAPEHtatkxDl54o15HQB5eUamRSSnb9Ifzef30jrrtoHesUuPXABHvtbNhYQ
	 I4cHV877eQlCxHU1dl6UMThLWJ63SJNFBXCFAO74UPrhVWZwrDtT7YiiM+K6Mumf/BxFQ
	 HAL/a8HL0MRNIouBvUhlgPnsCRMP+lon3grHD4hvtfLW3ARWKSTz5eXwLLagd1Cti6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qaL0mjsT;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B045606A31F
	for <ceph-devel@vger.kernel.org>; Sun,  6 Dec 2026 20:55:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B045606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qaL0mjsT
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-387486ad5abso4464349eec.0
        for <ceph-devel@vger.kernel.org>; Sun, 06 Dec 2026 12:55:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796590554; x=1797195354; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oZE8HRLek69ZSnBzMDabpW/dHkQUbCae7++Ef01OyBs=;
        b=qaL0mjsTc6ceH8M87bFCGBPVBm0zivjbevuuVbmMEyZhxHhV7HucW515qu4aseTnUd
         eSu5IQFMU4ZqvD4W+wT3mbR8v0dgQbDo1EKYIZBNDadmuTRIVjOy7S7t9FPhOhyFgGMs
         a0bJ31FZK7ATtII/JrZeQqXxDSLDXNOkclmo3CdTI1Do0vEDJouqzOyGebjYT1Z83uSO
         srsRVZ3z5pFgIoeIfXuGTaLmKNM6ppAXgWUZAGJ8FzdWlu3AMyD2yJ3sxp4AzZjc7eZN
         /5HbVKM2czE0fgMVPPJs8WGCxtnR6hVwCZiSCJjdoeweOnNqAJGJB7rtcGBgacBfnP/U
         Sy5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590554; x=1797195354;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oZE8HRLek69ZSnBzMDabpW/dHkQUbCae7++Ef01OyBs=;
        b=G+sBvtyD2bu38Y5tw2fJigt49BuSYPOJ+xE8CL1tBCwMwR6Mf1pAOsN3Y8E5vsrv9J
         B0qdcvkJd3FRWhZawG+ItrzTOvKRt2tK2L34XRYvlWkqGhAPNKOwLX0WXuiruR4TeX2k
         5IPbDK1Fsx/DcRsDXSbTY1Yj2zwZVXxV+d8o6eA8KBTyTQxMMq309+Gj+bdEr2kydrOR
         1apcRD4Al9xnaBNbEOr63te4Fkcj/n0WOQSVZdaf7Y70qOFgSEzgQ4PFIj3vgTMkp2d4
         2+qr2ywv5Ppo8tPjr7EwDVJ+GWCJ5jgQo5OSh3hc98a3F1bTEyzxHvBpfftKGIqG+ZwO
         p6YQ==
X-Forwarded-Encrypted: i=1; AL+hErE6NDndhWS3M1GBc6q571LVLqhERcVgLf0YdSnWw8dQaQpAdZ7HvOF6UYXZI5FKhjev7YVGCnYlehSf@vger.kernel.org
X-Gm-Message-State: AB4q+uEivs4W/9JcUJ6r4bK/909Ol/oXiQi+EnrGJf9/OYg3vdNpb+fu
	YIXeXoD0s0T7FtPpaX6Mb4X0dyopoVumetGk5U+KYNY3EEWTBGllx9TD
X-Gm-Gg: AZFdTZcYO14UrXvX5tI6H3pL3mxp8TxfZnZuhOSVzgpg7+lOoXp7KLum/sQ3jg07snw
	Jsx3n1iU38JkoDMtAff4JI1M8yhBQWdKSE9M1GQ9Cf2XrwvLNBoSVgAJoTGVCM/Eg6W9kQqjyey
	vWOXTgj5OIB4rIDm4LxtdOC6FdhtXDUZAcBamrRQiTNe3uJxRWzrZ4iPKf0dW3z5beI1f86A+C/
	J2mDdAFfFTLpskMYCYubsXOzHhiEA9hekzg+NHgg2GRmgoEPh7BN9hOkHw2av3fx2E0J8len2Ej
	BLH5pYbH52mbPSCb7SVGbAEArD7zZuc1Ff4PhzhQytECV6jc2MiRmXpLZ63NBtz4jk3VgrlzpPg
	3WDEc1tSwm+af40TAyd66fg8U/CYnaIiB5LuXmT8QaZaZS/tc6j69J6jYt22Xc8TQAm2XgpEYCz
	14sLM9D5uoFSTgM3XjGeA5JDfJlu0gV0QMT1OXEWlfL2nI6uT+QmYX54GsZTXens3JMhdWzz8Rp
	nZkYC7pF3fGXbb3S3v3bwmFNkYpntQsQaYoAUTPvSUCrSNoHrtYUHDj6G5K1k6dIgOZ0dZcvjI/
	1veYb6igBkhz/Pw3ogH+8s3NfbZdXg+Q6GGfajm48HITykwo0BlCO0M=
X-Received: by 2002:a05:7301:1827:b0:387:235e:da0a with SMTP id 5a478bee46e88-387521b827amr8273984eec.22.1796590553939;
        Sun, 06 Dec 2026 12:55:53 -0800 (PST)
Received: from w2lab-server.tailc55e91.ts.net ([137.132.22.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm38011848eec.14.2026.12.06.12.55.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:55:53 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 0/4] ceph: harden MDS reply and cap handling against malformed frames
Date: Mon,  7 Dec 2026 04:55:45 +0800
Message-ID: <20261206205549.1573571-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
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

This series hardens the CephFS client against malformed or unexpected
MDS replies and cap messages instead of triggering kernel BUG_ON()s:

  1. Reject mismatched or self-parented directory inodes in
     ceph_fill_trace() and handle_reply() (checking !CEPH_MDS_R_ABORTED
     before rejecting a locked parent mismatch), unlock newly
     instantiated parent directory inodes, and fail cleanly with -EIO
     (using iget_failed() only on still-I_NEW inodes) instead of
     BUG_ON().
  2. Reject LOOKUPNAME replies that carry no target inode with -EIO
     instead of hitting BUG_ON(!rinfo->head->is_target).
  3. Match the extra reply parser dispatch in parse_reply_info_extra()
     to req->r_op (while preserving MDS trace/extra replay) instead of
     dispatching purely on head->op and tripping BUG_ON(!dir_entries).
  4. Enforce CEPH_CAP_PIN (with a rate-limited warning) on incoming
     cap updates in handle_cap_grant() and ceph_add_cap() instead of
     crashing in __prep_cap() with BUG_ON((retain & CEPH_CAP_PIN) == 0).

Each patch was assisted by an AI coding assistant in root-cause
analysis and patch drafting, and has been reviewed and verified by the
submitter. Tested against the reproducers on v7.4-rc5-gd14d00a5fea1
(patch 2 was compile-tested on the combined series, as patch 1 rejects
that reproducer's mismatched directory snapid earlier).

Zong Cao (4):
  ceph: reject mismatched parent dir and unlock new reply dir inodes
  ceph: reject malformed LOOKUPNAME replies instead of hitting BUG_ON
  ceph: match extra reply parser to request op and avoid dir_entries
    BUG_ON
  ceph: ensure CEPH_CAP_PIN stays set on incoming cap updates

 fs/ceph/caps.c       | 22 +++++++++++++++++
 fs/ceph/inode.c      | 56 +++++++++++++++++++++++++++++++++++++++-----
 fs/ceph/mds_client.c | 11 ++++++++-
 3 files changed, 82 insertions(+), 7 deletions(-)


base-commit: d14d00a5fea1ee2540be6a2238314b7ba1e41f86
-- 
2.49.0

