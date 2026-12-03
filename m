Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267910;
	b=ulUmVnbMkFfp5fFdsIZltvf0TyNA63lknnFO0k5vpblnVExYswqWrvKqRQjsO6w0UZ3u
	 V1BpTbyU8sA+P6RzNj9sf3r3p6hHmt1FEZzmfPTph6XYMzYAznnElIQm7to+2Rs7QDolk
	 fokuuNyLQUG4B5Ti7mV1hxyF5swPsGdpn2HjbRYkYbkUtYvCjuxjrsfI9uC5LEO+zDWbj
	 ugrRMFwU/KhY4wl0EnnMV0NcBJnJvaxrs/WEYenPF/2eun/geAGkdybOUxNUTfi2X0vh1
	 UDrdKDeLezhTM+skQb02jD/L7dczrmu8p7nVC0s2wN706RkApqTyfC4u0pq/h8U2XHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267910;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-FangMail-Miltered:X-FangMail-Envelope:X-FangMail-Bounce-Flag:
	 X-FangMail-Outinfo:X-CLEAN:Message-Id:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=THGt+v5DLdQOBLkBO5ymDQgVfyaUxJ2mZmXH3dmc2ic=;
	b=fFSHA1ho/s8VOs2XEhv04EKC6GyBlOvWDQOsWeLXda/QjFLkCY0xYw2fXH6xrYHa4Nru
	 OXALTofPJpr8TU3qgbWk+KCOwPd3CiaaE2a+T6r+mXUK2GRhd2mt7PjwAsMk4Er3W6ba3
	 Lo1X7oLZHKK1D5SSc1IPpOLeuwJcdznZQnAPGfwuzQnLSgZbGhJMkJ2RZfnYuIPj64cp/
	 H7Wp4dnaYh8ZyX6x+I4U5A7NcdsezBkOjQJmI4S9IxfyfLUGWJx9aMoQU13oNvyQtZa6v
	 FGvqzsmpjuyMKSX2Xc4bmueLJrmfeqikSU2Cb0Nv665IuCjlYUttcTR9fKG0GPVkt9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5191606A686;
	Thu,  3 Dec 2026 03:18:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5191606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from ldzh.. (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak@isoftstone.com)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jg0FX1Yylz4cZV;
	Thu, 03 Dec 2026 11:18:24 +0800 (CST)
From: Daolong Zhang <dlzhangak@isoftstone.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Daolong Zhang <dlzhangak@isoftstone.com>
Subject: [PATCH v4 0/2] ceph: add compression_hint mount option
Date: Thu,  3 Dec 2026 11:18:21 +0800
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
X-SOURCE-IP: 221.226.109.28 unknown Thu, 03 Dec 2026 11:18:24 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B10DF80.000 by FangMail milter!
X-FangMail-Envelope: 1796267904/4jg0FX1Yylz4cZV/6B10DF80.000/221.226.109.28/[221.226.109.28]/ldzh../<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1796267904.6B10DF80.000
X-FangMail-Outinfo: 1796267904/6B10DF80.000/4jg0FX1Yylz4cZV/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1796267904.6B10DF80.000.4jg0FX1Yylz4cZV@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B10DF80.000/4jg0FX1Yylz4cZV

This series adds support for the
compression_hint=<none|compressible|incompressible> mount option to the
CephFS kernel client, along with a prerequisite libceph fix to ensure
uninitialized op slots in multi-op OSD requests are safe to release on
early constructor failures.

Changes since v3:
- Add patch 1/2 to zero req->r_ops in ceph_osdc_alloc_request() (and
  clear op->extent.sparse_ext after kfree() in osd_req_op_data_release())
  so early failures in ceph_osdc_new_request() or callers cannot
  double-free stale sparse_ext pointers or touch uninitialized op slots.
- Always place CEPH_OSD_OP_SETALLOCHINT after WRITE (including on the
  initial (1, -1ULL) sentinel) so that SETALLOCHINT never creates an
  object before WRITE evaluates its truncate fields on either classic
  OSDs or Crimson/BlueStore OSDs. This also simplifies the CephFS write
  paths.

Changes since v2:
- Preserve missing-object behavior for WRITE's truncate handling by
  placing SETALLOCHINT after WRITE instead of creating an absent object
  before WRITE runs.
- Rebase onto latest ceph-client/testing (3f90412e989c).

Changes since v1:
- Preserve existing compression_hint across remount when the option is
  omitted, while allowing compression_hint=none to clear it explicitly.
- Rebase onto latest ceph-client/testing.

Daolong Zhang (2):
  libceph: zero r_ops slots on request allocation
  ceph: add compression_hint mount option

 Documentation/filesystems/ceph.rst | 13 +++++++
 fs/ceph/addr.c                     | 62 ++++++++++++++++++++++--------
 fs/ceph/file.c                     | 30 ++++++++++++---
 fs/ceph/super.c                    | 51 ++++++++++++++++++++++++
 fs/ceph/super.h                    |  1 +
 net/ceph/osd_client.c              |  4 +-
 6 files changed, 139 insertions(+), 22 deletions(-)

-- 
2.48.1

