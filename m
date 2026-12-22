Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797920874;
	b=vg2WDUHDAQG6IFTow5EgYrF7m1M9zSHFaP2MuNKTRaG0qLLfrEDYU5Mu8DpdIv13cg1Z
	 TIPzQAddlHc1x+oq8EvTWt/QYwiVE1qFofFemTSlCxn/eK6/AADqYeRmACzhoOtmZJEHs
	 3v3HS76bJ4MAWBho64Q2kPZijpUSiKMxWZDdzMoxLkiu7dgvxh0+c1y8LsQs93WGvRTL9
	 cBtgfdz8pusB06MEMgUmwiGEb1YFjlkLYbyluxvClhxVG543zi1ueREagGnjvycjVKX4J
	 /bXCNveikR9sN6e/Q5BJUOWHnR+TUBKSOq7nGNmL9ojrY8x/w7OS6AT2kGC/UxBDCYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kLMweJsEkZBhNrgWxvJerJ/MFMBXqc9siDIuaF1lWGc=;
	b=SuTKjSXm6/+53cpJMDhqxPjXmVSJ8r2j0f43ddNH7+Y0KTpkiQlZ9VeaFiS5+s3Aalfw
	 1GRVbphNWY8sPZdhb1py0mZnPRDTi8cTvSHCKw/e36W7/fZL3Zqa2JnKhDcD7TeAs84jW
	 ccgsQIn4t5jg8Px1tBtk60LW+QvnTGjvQOt9DrnfqWHc3AC9LD6lTJyJrOgsNhUO0ZR59
	 5WYH+xPmz1N7STcICcG/L5/GiWE8/8S5fGuXm51InhxFGhMOlt8pYsvvlwiW48nVcSd9k
	 O3sg05cmIliwk7i+R9T6RklDa/o3w6BnIe71quGgpZzXjHNTrgaXKufArXPmg5iHT9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xKG4Qagk;
	arc=none smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03B15606A337
	for <ceph-devel@vger.kernel.org>; Tue, 22 Dec 2026 06:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03B15606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xKG4Qagk
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-681e3bfaee2so788452d50.0
        for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 22:27:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797920873; x=1798525673; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kLMweJsEkZBhNrgWxvJerJ/MFMBXqc9siDIuaF1lWGc=;
        b=xKG4Qagk3hSy+cDJFr6DHVeuvUodvmMktmvNFDcHBS9hA/D9DLN0u89Wn+DXv2KuIJ
         dvF7BjKp76k0azp7x1FI5aNRGoj8uKKCb8C8F1Urp1sZEGfrLEXu3aKCZrnKLQMM1e9B
         AaGyhhkHVuOcDOCpHKYTORe56O9/2Z+GtBl343+1kNc1adeCbrcKSH8Kitg6oUY9c2qv
         aXk0+oT5Uc8/5qWZxZeaypwtmW++LEDnz5eD46ABKsrAGYVSxLRU1jZUItjQ9O6z7oV0
         Jn4Yn6Cs3HYBsiSA5zuy0QC5OXCeWgDhZ+c5B24gDRkodZao9If+N/HlJl3gAVN4Oxef
         87uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797920873; x=1798525673;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kLMweJsEkZBhNrgWxvJerJ/MFMBXqc9siDIuaF1lWGc=;
        b=2d8NuIj1OpEXH5N1m+az/O7d6CYSTASHvEFXTRFQEphQpkWik5okbR418L2YAqV1/r
         V8IeVfFY4ZhKqkEAcOCEnAczRw/gq1DY2V65ZbK+TxWtRTOj0XBEAcyCobxzm4mZeDnD
         Ib2x6+hSg5q1RuC4tZIG+iiWCGyAJFOEqs+IPuuxQYowGzreJ66Qy8GvFG1mOk+z5iQj
         ue9LOqqgse72Lo8pT3MiSRERAkwPqy4uzYPLSf2DYCjHjPNv1fWU7iJl4rpjhb9lxsBB
         71d43NEDkVXzG9rkSwBeJQ9qeY7ot942/T/RWjhivjKKSedQRsb1Cx/9UkM9d09+naO5
         ERRw==
X-Forwarded-Encrypted: i=1; AL+hErEqaDiHy2xmBDZ/9UvqwdqOogcd7ifMajLZIeRUJsVdmZTZjhnxSvc60SH4YF8h7v5tLFIeJtblgb+m@vger.kernel.org
X-Gm-Message-State: AB4q+uEsuIkLjA0rZn3Axd6Ai8sHWezMrC5QYo+6Px1OINaMgQVo+vNQ
	OBNYZLQ6OmY+KrmCsg8RX0aIL3r/F0VPozMEKvALrdO40KgfSNf2GNZL
X-Gm-Gg: AZFdTZfbc9/hSDUj1Ytznejp0cHPE3GV9mVl5bVS63rBwgNtv9xsePmvBYIimL1N0IF
	v4fORrUvKf8r6RELqzq9JOKLR9gU9WNWPVZd/zneoUV9ReWUQoB0iltbgWYv1aGPwyMGW5bvESR
	hCn6ceu04WLliYTxvKN9tj6h+0EJemI+zAt++SHRZdB7OxvmRQVoYtNUaXKAlkutxyWbDQNAZNB
	aWK2Pl1QeOe/SIM7DOtUIsnqF9WM/iZus479IYh2o59Auo6uZwfZGJ765oVulGgetP1q1UHATSM
	59MCQoaQSCOTVPr2an59ERKFhdfhpyjxzKO2eMaKG1KHrMEmHv3GHfFZ7gbS4e1IRExU6cbPbFl
	J0XMWFJkdTOL/77Ap5/2eOD1rfVwoJEHiwhuittebxp2KbkQl+vi6NKwPtqhC4MB/uHr0PgDHIe
	hMcZl1IVVmfad59GBn6uF1zqdi6XmpPhfjmWOKXggUEcT2pRM5h4pJ/ZiiwS98eTxtQMFHXkNCt
	GL1gQtGOSiZmUU8htiNExpYV684iCe/u3NxbnQIZ55KPZ8fWS/VCRX9QSbfl0f7gtqdWuQTWqbJ
	DEEam28Zq6eXIczxndIeDCTiXDAzFbw+qjh+Nnl54WsDCGza7cXabICv
X-Received: by 2002:a05:690e:b87:b0:680:175b:5f15 with SMTP id 956f58d0204a3-6820e9a383fmr429329d50.4.1797920872905;
        Mon, 21 Dec 2026 22:27:52 -0800 (PST)
Received: from jdoh-CompSec.. ([141.223.124.60])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94be5desm3760322d50.10.2026.12.21.22.27.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:27:51 -0800 (PST)
From: Junwoong Doh <jdoh.kernel@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Junwoong Doh <jdoh.kernel@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ceph: fix inode refcount leak in queue_realm_cap_snaps()
Date: Tue, 22 Dec 2026 15:27:29 +0900
Message-Id: <20261222062729.1905662-1-jdoh.kernel@gmail.com>
X-Mailer: git-send-email 2.34.1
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

queue_realm_cap_snaps() walks realm->inodes_with_caps and takes a reference
to each inode with igrab(). That reference is kept in lastinode and dropped
only on the next iteration or after the loop. However, if the capsnap
allocation fails, the function returns from inside the loop without
dropping it, so the inode stays pinned and can never be evicted.

Fix this by adding iput(lastinode) to the early return path taken when the
capsnap allocation fails.

Cc: stable@vger.kernel.org
Fixes: 1ab36c9dfa01 ("ceph: allocate capsnap memory outside of ceph_queue_cap_snap()")
Signed-off-by: Junwoong Doh <jdoh.kernel@gmail.com>
---
 fs/ceph/snap.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 895968ab6a1f..177efb218075 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -749,6 +749,7 @@ static void queue_realm_cap_snaps(struct ceph_mds_client *mdsc,
 				pr_err_client(cl,
 					"ENOMEM allocating ceph_cap_snap on %p\n",
 					inode);
+				iput(lastinode);
 				return;
 			}
 		}
-- 
2.34.1

