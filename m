Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797485336;
	b=aHsgcqkfnTd8EaviYYAXinImueoVlhAYyWuZKuWMRCUuWmfoff+6MK/k0vMaKIK3Yq3F
	 n4o/ef//jWMTLJwnNf5+/JAxOSqbyJESr1oh7WmZXYCjLqJBR1ixDyv4IlZkCSfDZ0Z8s
	 be7/uNfQIO+IPPu36eWVCGQ7n3ALe+LE4vQU4ABn8J9yMo+NrJzYFs5wpr50y5oMfkhSc
	 NP0YAq1eTU+tGC6BqsMfxckqg0pXjmbx+0ZB2nzZ/c1/RY514EV9I8wHSfSLAtOAURjHA
	 64BZIHGCnGWvmcdSEr8jM+oZQzKX3QXLUrcFfeOt3Fa0oPsA+GhqZDHFhhHG17YkfLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485336;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xXB94cs36rKF4z0IwMs72AIHMrF43SFxAoEArnikHLg=;
	b=suX2Xb5G1TruZzzTpDnrd8IxsZNQAnya0Y4S+7dBc2aIU+NsZBoB4ghh5XRwPkgryrrM
	 Z3P8vLndlJQgF1CCOheEC9KaVTTvAi+YVqDXF4Xjzh3Hf8Vx9O7KT2JQBjOnRomRk/pQi
	 yQNIUKFnSaqbcFbXI7DAYIZqH9308uyVYQl7p/vTbhPyyrQ9/3Xc6w8b9ApAMfkj8PXO1
	 3TVivLGgl7KBEErC30SLrHS1bTH5iLCK4BHUsUe7/wije723d7G3NDH/PaoOBSFfGz2XO
	 w3booivoYU5Sw7WuQG6AVJXF1oTqPB5ho7Um3UipTLB1vEH4paChwChlyjTCggEEsDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ANfW3JPS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 024A7606A32D;
	Thu, 17 Dec 2026 05:28:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ANfW3JPS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797485335;
	b=O38Ab1dMz4b5qkyxjumu0AntugCVqjC09W/1Exflc4BeO3xdCAaFzCFF3q9k72GlveD/
	 m2jPMWVxq6vRJn9Epp/U5f6E/Pa0JNy7XDCUcnySz2urgVmVPLOZTQLswyQGLng+AlXtS
	 XEMxYQSwsWXQF30C7zQeODbCpYtgeRh2gdOkSSwbq3CjG/JLVZIxqCD1e863GZF3TNu56
	 2UYJp33dlLOa0DENveu0LfZ+4G9NVGzWLN6mEtZ8h99mmkJCh6F74mxuJZciIQNvUyYM4
	 PiF7lIggxM+GAcaJO80u2JW+WPF5+XFDOlBuevqUcU4MbPgaeEArRmLU9YhzT935VGA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797485335;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xXB94cs36rKF4z0IwMs72AIHMrF43SFxAoEArnikHLg=;
	b=Sf2VoE89IWJwY+MexjLZdBM4SCnbr5KDOU4W1qI5VKVZFJCWfb5RfSiTGCXdACdjAWPu
	 uEVrSnjPk16VLR0/zP7Gf9YZ3FTaoFvC7/SCpqXv1aEJQwSC/N3dyuaDIBT0D21eP8TeQ
	 kdhkbr1R5fPOMnfnt2xj6ynhwoBRiTLzacCPpTas21MmbhJayzDawIP85bwWt549fcIFX
	 pDHMfHI1tg4w42Q4PpGnOG88syePVYvhI2THqFbL6QA3DGYR7n1jSDEcXsngJec8m9vTG
	 t2rQGJiZsNPelZvIleSHs+1okuVbzseCVoIlpbJF98P7SlYhLjEwqibI80h7z5nupaw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2E8981F01564;
	Thu, 17 Dec 2026 05:28:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797485335;
	bh=xXB94cs36rKF4z0IwMs72AIHMrF43SFxAoEArnikHLg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ANfW3JPSBjPx3mVU66Ne4JdKL93AAA62WoMltr4mBdE6eWOgg3ePbtkxfPUk3ZSeK
	 xgcYhayaYvtl7vGp1Vwu9BkdtNs6+BBcBKjsmE5lTigQcU/uw3l8FbQIhoSII1g3us
	 P5bN0qyqHgds5lE2+aO53YNZFalTnR1Zstp7fldAB4TIt3Vw0UOKQ0vlnc1MHbPJ//
	 pw+fOKY16Eg9t/qtkcvXj7kgNfCeQQ6He7pHZ18dCF1XWOqXiLsgl2lCROOLgT+jiA
	 QVsSLyZkufFJI5IWZ7LADuoOhQlQY0sJTPSvnarES0aGVKY/Kp/U12X4Q7TZPZ7wvB
	 /ReAftlPJ/7CQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B142354A95;
	Thu, 17 Dec 2026 05:28:54 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Thu, 17 Dec 2026 06:28:37 +0100
Subject: [PATCH 1/3] libceph: fail a SPARSE_READ reply that carries no
 extent map
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-ceph-osd-read-result-v1-1-7267069bd580@clyso.com>
References: <20261217-ceph-osd-read-result-v1-0-7267069bd580@clyso.com>
In-Reply-To: <20261217-ceph-osd-read-result-v1-0-7267069bd580@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797485332; l=2609;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=S+YzE2GpxQFbBI0h+S8xNDGCUqcIqBAoNMDq+DcVf0E=;
 b=gVhQPUYXLJJFBIDeZ9ba5R5wAyhReYu9NdNe3ATiP73C2sra6T4BU0DncJDUQY70hTi2vv1Ph
 0Pyj2Hh4mrEDBm+zC2iIGudnJJ159+R0DhBAgA3YqlbnfrNdixHvRwy
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

The messenger parses the extent map of a sparse read only when the
reply carries data.  A reply without data leaves op->extent.sparse_ext
uninitialized and sparse_ext_cnt at the size of the buffer, and the
callers work out the bytes read from it (ceph_sparse_ext_map_end()) or
decrypt it.  An OSD always sends the extent map, even when there is no
data, so fail such a reply with -EIO.

Tested on a KASAN 7.4-rc2 kernel with -o sparseread and a test-only
hook that sends the sparse read as a plain READ of a hole, so that the
OSD answers with result 0 and no data (4 KiB of data, i_size 16 MiB,
reads at 1 MiB):

  read                    without this patch        with it
  sync 1M (no Fc)         0 bytes, as if at EOF     -EIO
  O_DIRECT preadv 64K     returns 359003648         -EIO
  AIO 64K                 res -1048576              -EIO
  buffered 64K            zeros (1)                 zeros (1)

  (1) the readahead fails, netfs reads the folios again

With leftover data in the extent map buffer, a buffered read hit KASAN
slab-out-of-bounds in netfs_read_unlock_folios().

Fixes: f628d7999727 ("libceph: add sparse read support to OSD client")
Cc: stable@vger.kernel.org
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 net/ceph/osd_client.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 683695e38ffb..4f058e6c63b3 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -3856,6 +3856,8 @@ static int decode_MOSDOpReply(const struct ceph_msg *msg, struct MOSDOpReply *m)
 	return -EINVAL;
 }
 
+static u64 sparse_data_requested(struct ceph_osd_request *req);
+
 /*
  * Handle MOSDOpReply.  Set ->r_result and call the callback if it is
  * specified.
@@ -3967,6 +3969,18 @@ static void handle_reply(struct ceph_osd *osd, struct ceph_msg *msg)
 		       le32_to_cpu(msg->hdr.data_len), req->r_tid);
 		goto fail_request;
 	}
+	/*
+	 * A sparse read reply carries the extent map and the data length
+	 * even when there is no data.  Without any data the messenger
+	 * never ran the sparse read state machine, and the extent map of
+	 * each sparse read op is still the uninitialized buffer it was
+	 * handed.
+	 */
+	if (m.result >= 0 && !data_len && sparse_data_requested(req)) {
+		pr_warn_ratelimited("osd%d tid %llu sparse read reply without an extent map\n",
+				    osd->o_osd, req->r_tid);
+		goto fail_request;
+	}
 	dout("%s req %p tid %llu result %d data_len %u\n", __func__,
 	     req, req->r_tid, m.result, data_len);
 

-- 
2.53.0


