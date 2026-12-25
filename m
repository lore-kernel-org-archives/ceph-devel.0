Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798208586;
	b=4gh7j8SfSIk6XfNf3SGpm3HLlGlj98IP5DXBGvrRTTJAgA1rY1Yq9Ra3N2oTwl760z5b
	 vcvdIEw9YuJC4y3Ib7AThWlgBK9az9iZFR4eZBDi3ZFYwwN7eVlt20RH5+U4zjxiCdrA8
	 4LdalfpOPsPjmDi9CcCrrVoBj7xThl/CIZLIj7vH+9kZtggGqlYFh0xp+D3mB4QHm4ULv
	 wWrxZV29gJXfLRpBlmFUQ6c7zsze3YsdPKQUVsz8bsCb5pZRQ8eUyMkZhgSx/LUQeYyYC
	 RJiKmhLfcEvb1+8ee1gNXRcO4km0BOD/NFmjsE3Ht0Pmuv65jkwn5ZfvRuC+e4awfJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798208586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4PUZbcNtcOGVQ3+kApO4f52C2pyrvrirGX23xwQ3DOY=;
	b=xSGVTjPlOQUnzTF1zqTWjRu3KLQwBPmAenO9gLsfEBNq+MCMUsMYCGUFBKyt20MI2i7f
	 6/oouu3RZfk3A4ARYl/FTJ8Xa+0yZ7m7DIzEGHFNYXMnSrTlQCBEep1BOBKvcHdXIlNch
	 wEai/5iwhDABLJOG35QkhUt4RphKBfhxhhRfWTQflsOOauKmjWEHqwNYSa8ORPkqI3OvI
	 6XzVsTZoVTcIYRlYUWGHeYB0OadywsaVtnzKedRDfXaiPyi8yQXfm/GpRsZtRRbTycOYe
	 bYcNrBm3CfQu/x59/mKs3MG2l5toWp2LLzwkHTzIb0FzGf/mcfQPY7udemU9a3ezBMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RpSh36Z4;
	arc=none smtp.remote-ip=74.125.229.130
Received: from mail-dl2-f2.google.com (mail-dl2-f2.google.com [74.125.229.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C84606A31F
	for <ceph-devel@vger.kernel.org>; Fri, 25 Dec 2026 14:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78C84606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RpSh36Z4
Received: by mail-dl2-f2.google.com with SMTP id a92af1059eb24-1b345449fcbso691526c88.1
        for <ceph-devel@vger.kernel.org>; Fri, 25 Dec 2026 06:23:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798208584; x=1798813384; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4PUZbcNtcOGVQ3+kApO4f52C2pyrvrirGX23xwQ3DOY=;
        b=RpSh36Z4Mn7jqf1Q7cF0xbF3YPFdS2ARNFn/x6BTNVvWvzt7WB4+c+07kgI/2lAKqJ
         yNYsGmmBgL4Yly8pMhmmvCh57v2nk1XJRQ1ilviXF/S5NedXPAYWMXym0rru0+eAXBYn
         PprdLHbJ83TRrtRK9SoxzMjnIVdeNAvgZUDXamjr7lrNtWcWrcFWY+c1hc3KKWIBLbTg
         Uwa8AJvWBF+VxOxvmFpyXXS5IRiu1ExgopOKCD2l+Ck2kPkQAPIrTR5mZxw3V7dic8YA
         65okx43scU3O3flG/0eODjOtSJQOZEaDCkTpcvkJvFVtlkqkXkhH7KiM4gswviUaUUY8
         xG0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798208584; x=1798813384;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4PUZbcNtcOGVQ3+kApO4f52C2pyrvrirGX23xwQ3DOY=;
        b=OBKvN985CAFkjK0YztW7wJx5sx84Eh4nWJln+7UvZYtcrs/uUl38VT36ZzYTz3htC2
         /RDTmiamsDU0LvEi5KA5fetEc7aCDZskhRxKHGwuf7nkmq4KLdu+Z8EZwS96yBdWf1Bl
         khhfSz6djuP9b8nyX8LY0D2nDbpjSB22QGRip/VPxMKPtfgLXQF304qaHSwgTVlNCsok
         H2C7AmcT+lm1ECNIWOytmH2bx5Jc/RXvqAMTkIG1LDvuOirqmzRpeaZmOdCR+dygiJxC
         iLRQZ/0/A1lYQY4sVlynI4LJX/fij+yfjQfXbe4WIm297QHizHO+Q4ZAQaMkqZ8Lou92
         Sykg==
X-Forwarded-Encrypted: i=1; AL+hErEpIyDw52ZtwIbSN8eE6NkAvxURdonwLyCUVoZAKYLaPag8amwKUYPBFPqL9UWGk+Zj8OGdx/M6/AFm@vger.kernel.org
X-Gm-Message-State: AB4q+uEwU4ECbUt+7Mo5M8KxMhX8rqDcrGukD40a52l2jGgSpQy36XYv
	YTgmu1e4EnblyPhP6QQ7IyP+MMwxa2Dhr1aSDCtAo3Nu0G2nGIP8acP7
X-Gm-Gg: AZFdTZfbZ2AAszpk90VvUPDVvzVaM8DAbzhVkrb/1ogPGz0mfkMpeJTviyKPPKxkcJC
	MKu4J+gkUG7eWmGgq2CRYDerzQkRN5jQJ66Z0u1fg+FIJLWS3fNPQgRIZbFrYtbvHp4fAcPTTVm
	ygXT2vJRutkfeHAHdtQSgISJpMEeE6mof6mALNy6w5Ak4Rq7PSjnsXIYi8m7TmVXtOXnStDMXiN
	9sRponfl7/Kp7PNrXCNL5vXl/kkQOpPFgy6iGfvMrZ02FvsGQ2URKXd1GgtwplCvGZH0E9GYG6S
	2Jst4oI71zwGRlV5T4Ox/lcYfn6YqBH8pf03uefcgQlobJggZUWCzSIxdNEXjC/eB8mDBZs5st+
	x5lLUPclpdMU6Ngax8ZGrcG8e6yDbjdEgeUMXz/Rmlguw+6O5FjPNsfApvZB9JoOthqoqON3pVX
	Z7FCkY34miXhJwF9d7VODNseINj0VWpMnD4LsLIDcsNfDe9a1ES2LV1I+tgvFw8nzPWqLnB4T4d
	8SJFb4qgea39QWL3g8FA70Nre5lN+G9yZitcotzF2jrVZ7g8GhiPk5SfSbEJnjEMZubdzeFPPBj
	9KZsono8JIPhk534i2X+YBVbSoLNthtLGwylQMl7b/5qnkEPLvM1BP3B8boKEQ==
X-Received: by 2002:a05:7300:3b1a:b0:38d:8e2:1cae with SMTP id 5a478bee46e88-38d08e2207fmr12304313eec.26.1798208584379;
        Fri, 25 Dec 2026 06:23:04 -0800 (PST)
Received: from kernel-lab.tail5e91bb.ts.net ([38.80.189.151])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm15475779eec.27.2026.12.25.06.23.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:23:03 -0800 (PST)
From: Yingjie Wang <flashhhhha@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ceph: fix NULL pointer dereference in param_set_metrics()
Date: Fri, 25 Dec 2026 22:22:58 +0800
Message-ID: <20261225142258.3718783-1-flashhhhha@gmail.com>
X-Mailer: git-send-email 2.43.0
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

create_fs_client() adds the new client to ceph_fsc_list, but fsc->mdsc
stays NULL until ceph_mdsc_init() is done.  If 0 is written to the
disable_send_metrics module parameter in between, param_set_metrics()
walks the list and uses the NULL mdsc of the client being mounted:

  BUG: KASAN: null-ptr-deref in queue_delayed_work_on+0xd3/0x160
  Write of size 8 at addr 0000000000000c28 by task metrics_race/300
  Call Trace:
   queue_delayed_work_on+0xd3/0x160
   param_set_metrics+0x14e/0x1e0
   param_attr_store+0x199/0x300
   module_attr_store+0x58/0x80
   sysfs_kf_write+0xf2/0x150
   kernfs_fop_write_iter+0x3a7/0x570
   vfs_write+0x6be/0x11d0
   ...

The oops leaves ceph_fsc_lock locked, so later ceph mounts spin on it.

Add the client to the list only after ceph_mdsc_init() has succeeded.
Taking ceph_fsc_lock there also makes sure that param_set_metrics()
sees the initialized delayed work.  No wakeup is lost, because sending
metrics needs an MDS session, and opening one schedules the work.

destroy_fs_client() still calls list_del() when ceph_mdsc_init() fails,
so initialize metric_wakeup in create_fs_client() to keep that valid
for a client that was never added.

Fixes: 18f473b384a6 ("ceph: periodically send perf metrics to MDSes")
Signed-off-by: Yingjie Wang <flashhhhha@gmail.com>
---
Tested on ceph-client testing 8b09d6b21963 in x86_64 QEMU guests with
KASAN.  There was no Ceph cluster, so every mount fails after its
timeout, and sending metrics to an MDS was not tested.

 - 8 threads mounting and 4 threads writing 0 to disable_send_metrics:
   the oops above within seconds without the patch, no report in two
   35-second runs with it (548 mounts);
 - writing 1, starting a mount and writing 0 while it waits for the
   monitor: the metrics work of that client still gets scheduled;
 - with ceph_mdsc_init() made to fail with -ENOMEM: mount returns the
   error and no report.

 fs/ceph/super.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/super.c b/fs/ceph/super.c
index 1d6400b5fb30..31b3a6375e18 100644
--- a/fs/ceph/super.c
+++ b/fs/ceph/super.c
@@ -934,9 +934,7 @@ static struct ceph_fs_client *create_fs_client(struct ceph_mount_options *fsopt,
 	hash_init(fsc->async_unlink_conflict);
 	spin_lock_init(&fsc->async_unlink_conflict_lock);
 
-	spin_lock(&ceph_fsc_lock);
-	list_add_tail(&fsc->metric_wakeup, &ceph_fsc_list);
-	spin_unlock(&ceph_fsc_lock);
+	INIT_LIST_HEAD(&fsc->metric_wakeup);
 
 	return fsc;
 
@@ -1402,6 +1400,11 @@ static int ceph_get_tree(struct fs_context *fc)
 	if (err < 0)
 		goto out;
 
+	/* param_set_metrics() uses fsc->mdsc of every client on the list */
+	spin_lock(&ceph_fsc_lock);
+	list_add_tail(&fsc->metric_wakeup, &ceph_fsc_list);
+	spin_unlock(&ceph_fsc_lock);
+
 	if (ceph_test_opt(fsc->client, NOSHARE))
 		compare_super = NULL;
 

base-commit: 8b09d6b219638e86a0f1a01e6035f742eb3c7a25
-- 
2.43.0

