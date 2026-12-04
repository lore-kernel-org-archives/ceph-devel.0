Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409906;
	b=WMA//lelbOTuxfWBAdU92zvknZHgp9vML5oFrW2f/l0MlynSoym01Ruq9OpifXbvhGp+
	 LTJlJBABqPrSS9xnRXY011CGTwkawZBz9IJzRTuCrMPk8DZk+xFWabmhltD15aq0OCasW
	 i393ZXKukCh/X2GnAp6Ndh0Ok9L7yi0EBRd3ssyBKhsattfgAjVYDJPl/ilXKDzEmJR/d
	 cbkDynO1u0miFVb7P9PPhKkE95pdBPfptNF9A34kX5FVtl1NmEzVQHSP0tvRxQKmGJIIv
	 3JjPZkek//E+GZyC3rHGn91X1KGsep3acLXg9XqMWqgoSYL7Y4JF6+rG55FK7aLDwLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mNY0wE2vZI0TadZI7eIMBdh1ThSUt9mr81cGRI03Z6Y=;
	b=JCFV4O+6djPGfZXvcUmM41kmJs5d7cVppVsuDm4/CVCm70Xoj1sETvkFxuJWsht44V0a
	 6C076E+KVaWGuWUUx0J37u3rdPZdZWKzhWKb63aY7fREPsMOoHw5ClYHlcMq0KJhU4RoB
	 KhOljwAK9B0hruIBlbTTsVvkFHZni1FJxWMkE4ggRTjDbcBOdXGn/kt3VvUc1MYphAaqM
	 ADxVveLzkZpkBB9IbBGDzv7vnb/waoyOzNAhXeVfs4raKRBbyv6oTDBKQcSOKg94AZDlO
	 6QvIjj+epnUx+6Wo2F6Fk/1UUv418AVB8oYEqOQvLdcrRcjBt0A1tVjWkqLIH4bEyGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qv9wkzCw;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36CDF606A6B0
	for <ceph-devel@vger.kernel.org>; Fri,  4 Dec 2026 18:45:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36CDF606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qv9wkzCw
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3869f03af6aso1592224eec.1
        for <ceph-devel@vger.kernel.org>; Fri, 04 Dec 2026 10:45:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409905; x=1797014705; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mNY0wE2vZI0TadZI7eIMBdh1ThSUt9mr81cGRI03Z6Y=;
        b=Qv9wkzCwqwbA4tV06udnEyy+t6kke4oO8/x+E/NlAMb6T3A9ES5as9Z4rUu6owb8vT
         uMah6GpFX2JyxoQ6MGtL8W3QOjjlG+ypV6QtaaTR3RFKxF/p+I/2ZPF4JHajzABQ0HV1
         oGj+pFnpcybzU2TkXMulwk2+Zsz5FuJTrSQ/4CdBf7ffx0Nx6WPnXrCgRvwKofzxcwGO
         +NonhlBhISmmM1OzVLZ6zIPSo5QN/WstUnyIcAckr9ZO2Vfb6ybaQxUdCRpr7YE/8YxN
         zIK/dBDwSZEL/zXYz7nFOuYpN9P9sftOOmgQ9ikTOA4AnTc9FilzYohk6iEyK64AMd1h
         n31w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409905; x=1797014705;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mNY0wE2vZI0TadZI7eIMBdh1ThSUt9mr81cGRI03Z6Y=;
        b=PUSvp8fFr8vnIkfchESmJX3Zs89y8ubyRxcAeAbD9Kzn3aVTV/OthDMC35p102zugk
         69KeIifA+oHhLZMfK26GXDTYne5NZJFPoKE5QIebiq+LIbl8xdkbaQa/OooAe830vHW8
         fa1RwkVCeWEZ0mSNn2oLQJyNH4RlfqGnbqF+7tNMDY1u25595rrfJHSE/RlJwt0ZJaLO
         4vbUGyBhtVhiRMiAAdeXZJ/+llw0s6AveS3SbXmsPLizOzt0+JZt3CRxHEWPzESbNXFO
         HNC/+jE389klXMwz3zmqMKzV7X/avdabD73tcwYFTpj6fqG9h9U9pH5tzr14KJEc3EU8
         5yWg==
X-Forwarded-Encrypted: i=1; AL+hErHh+KeVe7q5+iaO4wHhPTGhynl4bZausx7v04Rx6OTx+n/5n97W/dLhzMDuhPtmxaX70Ve5vtEQP86E@vger.kernel.org
X-Gm-Message-State: AB4q+uHEKfMjGkKenmtmxGmtVf0ffggEPOM3mnfIEbgNPXn7+R25lFPc
	sw2jjeYmjyI1omzjRoPJNELwRMgaJDavfPbmlxJRWcOLPdkzBLIrbP07
X-Gm-Gg: AZFdTZdvsuN5B1rvhsjVB/sJmb91IfIKTbnlwNH4Z3pHV6Tj9Jp64jOc3DwwHi+hj1D
	h49x1gpMXuO0w3ukhCKRZTuaLc0kAZb1QZyc1fnYQ0xqUr3c6p0/O9Eo3We74kGIqcg9L1ITjix
	3Hn+IALLwYXCBF8iWPp9Wgz3mJXYdaheEL/idV5SPAiwOvATBd7IhIqRSnFtMp5/nDR1bR7vPn8
	L7/3HrNWRavGe6+/dv2BwUcwpZmXi3xRWDRKYeE78TCz7QaqoNl3fQwJgOVZ9LZF+lJwQQGb0U2
	ruaN6zTJ1uiihvXH/PA2fr8sVWgrbB/uCN7saQiQV8KkJv0Sm7XzYh68059Smkpq2RLSQi2T7dV
	K/gci3IfOKBffO4hcljEPoyWFcGJQc8YuZLPbo/VmPTfd2SWxR7d7rC0dP3lfASIFNg8RordxAo
	N1UisFsCHFP/FAvZyi0T9XMiv4snvcuFPnB/DsWVWJBStIIdGNciiW1K/rbzpOwj3nAt1JRHFCh
	9tOISX7nQnhA34TwLWgmSDIGcU6i8zu02Ajg0hVLcgb0i9MHirXsCA1G/ly/Kgttl3Ui4Rh7aRa
	RBPktlbdNHfShfBG74ON3t/BWH4jITvgu8T1dcBG84xan/Cqm05TOVGTUMILlYeroy0=
X-Received: by 2002:a05:693c:80dc:b0:36a:2f6c:490e with SMTP id 5a478bee46e88-38742cf7f94mr5748957eec.6.1796409905071;
        Fri, 04 Dec 2026 10:45:05 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm11201433eec.0.2026.12.04.10.45.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:45:04 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	Max Kellermann <max.kellermann@ionos.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ceph: Hold s_mutex while waking up session caps in check_new_map()
Date: Fri,  4 Dec 2026 10:45:00 -0800
Message-Id: <20261204184500.1685696-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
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

ceph_iterate_session_caps() says that the caller must hold the session
s_mutex. The iterator drops s_cap_lock around each callback and records
the current cap in session->s_cap_iterator, a single slot.
__ceph_remove_cap() leaves that cap on the list so that the iterator
can finish removing it. This only works if one iteration runs at a
time. Every other caller holds s_mutex: remove_session_caps(),
ceph_trim_caps(), send_mds_reconnect(), handle_session() for
RENEWCAPS and FORCE_RO, and the debugfs caps file.

check_new_map() drops s_mutex right after ceph_kick_flushing_caps() and
then calls wake_up_session_caps(s, RECONNECT). Session messages for the
same MDS are handled on its connection under s_mutex and can run at the
same time, for example CEPH_SESSION_RECALL_STATE, which trims caps with
ceph_trim_caps(). The second iteration overwrites s_cap_iterator and
clears it when it ends, so the cap that the first iteration is working
on loses its protection. If that cap is removed and put in the meantime,
the first iteration then follows the list pointers of a cap that was
already put.

Move the mutex_unlock() below wake_up_session_caps(). The session is
locked before mdsc->mutex here, which is the usual order, and
wake_up_session_cb() takes neither lock.

The missing lock was found by a static check that turns the locking rule
in a function's comment into a Clang context-analysis requirement on its
callers.

Fixes: 0dc2570fab22 ("ceph: reset requested max_size after mds reconnect")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found by a compiler-based check, part of research at UCSB SecLab.
    The locking rule stated in the kernel-doc comment of the called function
    was turned into a Clang context-analysis requirement (__must_hold) on that
    function, and Clang 23 with CONFIG_WARN_CONTEXT_ANALYSIS then checked every
    caller. An LLM was used only to turn the comment into a machine-readable
    rule; the report itself comes from the compiler. The patch and changelog
    were drafted with Claude Opus 5.5. I reviewed the patch and take
    responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64, clang 23,
    allmodconfig). Not runtime-tested, and I have not observed the race
    myself.

 fs/ceph/mds_client.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 3791fc627714..61fc8bb826df 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -6005,8 +6005,8 @@ static void check_new_map(struct ceph_mds_client *mdsc,
 			mutex_lock(&mdsc->mutex);
 			ceph_put_mds_session(s);
 			ceph_kick_flushing_caps(mdsc, s);
-			mutex_unlock(&s->s_mutex);
 			wake_up_session_caps(s, RECONNECT);
+			mutex_unlock(&s->s_mutex);
 		}
 	}
 
-- 
2.25.1

