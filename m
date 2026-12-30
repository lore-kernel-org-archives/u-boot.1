Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26627606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 13:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=p72dXA//;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=RAQceQbX
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E2C5280AAB;
	Wed, 30 Dec 2026 13:48:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3sM6t6bKQ2uw; Wed, 30 Dec 2026 13:48:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0908A8079B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798638514;
	b=A1ps8IBlCIJJaZRIkNZE0hzurzGAsnyBAhQn8tzSZ0ih03/sq35pWv4w5Wx583NMt+3d
	 xuEFnOpkGck047zozpD2zRjiCM2KGdGXareWGqRcpTgeYpDLZHjPYkaPLmj/9W8lfiPjC
	 Lm0yzBGBZVN64bvlQ0yXplK6JLr76ukA3N7Ncbj5Y9SksApneiEW6Sb/4YCB7gMVOa2ZI
	 jSTpC86ljqvPiF36BW9UPHEwlUitmimni+15P9arbCMsCaNUSKggZ6OksHobEJM8HZNxJ
	 yQQK1PoMtTFgxuYUKHV0d/2DBb2QwYYED6fOsaH0D5beQrcXgTP65ViwxFm188r8r7w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798638514;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=5WOUbyWmxzosha2ZSxW6yrRg+2Vvs2arxbkVk8qhjPU=;
	b=eaj2RRzva7uD5EmJI4Bq6M5j31d3ToQWqTl1CySR/oJFCkmVz0qRpCUUzr4oQNVzob7I
	 FQIU5SCbSuQhqi/ZaZ3YpB3mERrotCjAPdAnypPthMzqoyrjy9rLIeHHdA4J6yhtVecIc
	 Pca39aTVUmnA8JkK06E/LuYLGdAHsSxGWz18vqGkUcj18m5iTL5Is6LvmmHnAGJ9Ua2cz
	 3lg0kGfjZl/ufCQg6pMvLtKdkBJ0HGbv2HHZYemD+S3UvWNhzciDS2maiLZO54x8IKeVp
	 1nyn5DiPI4jtJwytPT/J7ke0rIaBkVFtCeHU0hw58/hhCF880P+lXT02IzAUDdfvYmg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=RAQceQbX;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798638514;
	bh=5WOUbyWmxzosha2ZSxW6yrRg+2Vvs2arxbkVk8qhjPU=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=p72dXA//N/gXmEpGu8xuW0jTYRwk6kmVqKihym/18gwlZytlP0K6iQjZdCi5rpYzV
	 Cx+E3inztN9mNHRyUONLXgxgqWHI4NE/klwTWVb7ruPn+x+XzEykf96uJQ/8OSSnJa
	 VPAeqribq8Odbg3cxr3YOZH+Gu6BpTICpdrTJxMCPruujWrMqAgYjW93VC7clOjTPG
	 pyNbosr3CiRgmJS7tHPMiCLcrtgtFNVuMqk2UYJVYTjP8wpBGm4azuABTxxuDAvaUs
	 +aKgyt3X6vg7OHhhsyZckc01u8n3qvdgrSGaJ96TIxO8Joglxg7JEg7QyaqYZEwnUc
	 zowW9c3BAOeAw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0908A8079B;
	Wed, 30 Dec 2026 13:48:34 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 95A0E3F3
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 04:57:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9308780881
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 04:57:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J7ussnb9qqJ0 for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 04:57:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 36F5F80879
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.123;
 helo=smtp-relay-internal-1.canonical.com;
 envelope-from=aristo.chen@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=RAQceQbX
Received: from smtp-relay-internal-1.canonical.com
 (smtp-relay-internal-1.canonical.com [185.125.188.123])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 36F5F80879
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 04:57:32 +0000 (UTC)
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 41A873F6A0
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 04:57:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1798606650;
 bh=5WOUbyWmxzosha2ZSxW6yrRg+2Vvs2arxbkVk8qhjPU=;
 h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
 b=RAQceQbXUXzgVNMAAj/Ec1AvUQUXvsedK9KpubH9ljDeyJNe0HRxZvsrMe9O4JXxR
 9xPe1+CHfEjtR+pC2qJAmN3cBFlE/ynZmWuJe2jyffzsrfp5+wGnjEZEv1fQUqkUbM
 x92sftv9JRYYRWj94LT9wao58mpojBZU77/VfdNcVY3XaYqVUsSS+O80ed7vkCSHH9
 En31fYrSVaxVrnbR5/mTRh9CxzuHKqKdwyAPkgkDKgwlEZssCeDviSq+Dfz8l6no/z
 l1zd79djfY0N4W0n/G7pCy0Yx5vVn/cGhM2IlqeDgxF4WpR+OlFLe5ByVIiW49urbf
 j1oBcOPvFcv1Yah2sdAbCn8yMVcNmFH/BOIB804s7Y9NWjpUgpYmqMNFffvlUwA7RU
 C8fZ3YoRQ9g+7u4lKtBfCOBG1p4FtwHlMqEcgvdTWHRKf/X0q7lyOtpxhc/r+vBBOz
 HIQQmHmMoL/HMaiEuhSQnvvN2WKxW6Kc16SUS5eiq6BXHtMntoEo672IV4Dh0t/jpv
 E3ldffPSBSiCxpPiYuV+Z/r83NusTnLjePGjEFfNTSUs4wxDmg5uODTmByUQhyAc1d
 zCeIwb0x9iyw3/5NqZ7tVklr64+GN5a+pRdLtYojaJR9fdMEhBX4nf8P5Yr25GDfWj
 b86BH1yPAPJjCHivAJfvQ8K8=
Received: by mail-pl1-f198.google.com with SMTP id
 d9443c01a7336-2f400b34631so98392695ad.2
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:57:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798606648; x=1799211448;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5WOUbyWmxzosha2ZSxW6yrRg+2Vvs2arxbkVk8qhjPU=;
 b=eoWrMQ5hlixHud/Ioch7lPs/gGxucSQ1n7ge0r35PVwpTCJj8zT5EsXw1CF/B7QYSc
 mUZ9lPsBKaldsmUrSY7hCH3f8W9A4bkC50kqq/OOlLE/BxoN3SC7ladVPvhtG/2JQdmj
 3Ht6f4SaUvxtvMNop41XT0E/BwLMf4W9xFOc2S3NZJp0IQPevnfStreZecKMiXg6nNLO
 ZsTJRYrmccK1e7xvNL+yhRrUZ/GTAU8OHahzxR5CBszxyt8GJNEHU/P3/1SN3z+7Q1ZM
 qyAEt+wYOMS3D9hjl+NxRdLUE8vFu1D3ITUK3YLDOM8FoUtsfoawMcIrfu+GgLs7i8N5
 K6/Q==
X-Gm-Message-State: AB4q+uFkKhLnsO8/05us/bzD7wtN2Rpn/uSCSlZo4rC26AkMDsmwnVzl
 w8T56uJqyNNBwbUXCGq/kCpokywgkvOB8tsMzq54sXboWW8vVI4h2zs2E/Qrs4b/OLG2NAZdTCR
 TUmHgFTLeFz/mHkLLGBMZmBIWN3TOPz3tRxGA3V4vIU8lEZKIG8XGoH+09luIP0G4cHnCbNa7Oo
 LbTFWyg995dbSobImS7A==
X-Gm-Gg: AZFdTZdoPQvNrdGwTiMs33tNDaceKxmDwdlKKRsz+nmZX1WUVDe0KFL6NvrRdsqvFb4
 rhFcd99ZYa/S/v/j2+jw/CLYARmFaFvIlr8Mhme4o2GSTkVaZ4v95llE/GdeVdUR3ymYxJOwtJU
 rI3NoQMgBLsMz+gJaymjRuGmKG2U3/Yp5UaariqTGsQtZoQX7JNFKdTvZ6TaTrMrGMgWkmrcR0S
 x5cogKEPDKcU9uJaR6yF1tRkv3qdl4KOy7oIELN5A6SyAESG77/pmIoepxtfPeylQCii1yIfWei
 iZ+SxN1Z339anhc07dgTHvktSSFI2WTr3BG4gFEJIzlSiX6lw2xVofljQhOZprlRjoZVwgheBHY
 v3edIhYWpXOUGx9ali8vYqPaE1WVZ5ZoXG3TF24GRzg/wzB6fkZGfeYSYpkxXvQh8s/U9iAF0Li
 KFQUe7kIEkmE1ek0+ifvGH5wZCecP5Rpdy3oe9wgSsqvHHAcDl/JhVohsMK9zXwrTPMUi0pidNU
 aaha7UkPQ5QQAAMCr4=
X-Received: by 2002:a17:902:f64c:b0:2f5:45df:7d3d with SMTP id
 d9443c01a7336-2f77210da11mr206592845ad.6.1798606648520; 
 Tue, 29 Dec 2026 20:57:28 -0800 (PST)
X-Received: by 2002:a17:902:f64c:b0:2f5:45df:7d3d with SMTP id
 d9443c01a7336-2f77210da11mr206592705ad.6.1798606648104; 
 Tue, 29 Dec 2026 20:57:28 -0800 (PST)
Received: from noble-uboot.tail872496.ts.net
 (2001-b011-3808-dee5-288a-331c-9741-5a56.dynamic-ip6.hinet.net.
 [2001:b011:3808:dee5:288a:331c:9741:5a56])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f246264551sm23611832b3a.30.2026.12.29.20.57.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 20:57:27 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Sughosh Ganu <sughosh.ganu@arm.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Marek Vasut <marek.vasut@mailbox.org>,
 Aristo Chen <aristo.chen@canonical.com>
Subject: [PATCH v1 0/2] bootm: make the kernel_noload buffer respect bootm_size
Date: Wed, 30 Dec 2026 04:03:00 +0000
Message-ID: <20261230045501.1529384-1-aristo.chen@canonical.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 30 Dec 2026 13:48:30 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A compressed kernel of type kernel_noload is decompressed into a buffer
that bootm allocates. Since v2025.01 this buffer can be anywhere in free
memory, usually near the top of RAM, even if bootm_low and bootm_size
restrict bootm to another part of it. Up to v2024.10 the buffer was
inside that window.

bootm allocates the buffer before it has seen the reserved-memory nodes
of the kernel's device tree, so the kernel can end up on top of one of
them. A board that wants to keep bootm away from such memory sets
bootm_low and bootm_size, and for this buffer they have no effect.

Patch 1 allocates the buffer below bootm_low + bootm_size, in the same
way as the ramdisk and the device tree are placed. Patch 2 adds a
sandbox test: it sets a window in the middle of RAM and checks where
bootm decompresses the kernel.

Two things to know, both described in patch 1:

- Only the upper end of the window is enforced, as for the ramdisk and
  the device tree: if the window is full, the buffer can end up below
  bootm_low.
- A board that sets neither variable gets their defaults, as up to
  v2024.10. The buffer then normally stays below gd->ram_top, so a
  buffer that was above gd->ram_top until now moves below it (qemu_arm64
  below).

Testing:

- sandbox on x86_64: the new test fails without patch 1 ("Kernel
  decompressed to 0x7a00000, outside the bootm window
  0x2000000-0x4000000") and passes with it. test/py (with "not
  event_dump", as in CI) passes.
- QEMU: "bootm start" and "bootm loados" on a FIT with a gzip
  kernel_noload kernel of 1 MiB. Address of the buffer without and with
  patch 1:

    qemu_arm64, 2 GiB, window 0x50000000-0x60000000:  bfe00000  5fe00000
    qemu_arm64, 2 GiB, no variable set:               bfe00000  bd200000
    qemu-x86_64, 6 GiB, window 0x10000000-0x20000000: bda00000  1fe00000
    qemu-x86_64, 6 GiB, no variable set:              bda00000  bda00000

  On qemu_arm64, gd->ram_top is 0xbfe00000.
- Builds in addition: qemu_arm, qemu-x86, qemu-riscv64, qemu-ppce500,
  mx6qsabrelite and imx8mm_evk.
- The series passed CI on my fork.
- Not run on hardware.

The series is based on main (af98660d596) and also applies to next.

Aristo Chen (2):
  bootm: keep the kernel_noload buffer below the end of the bootm window
  test: fit: check that the kernel_noload buffer respects bootm_size

 boot/bootm.c              |  7 ++++---
 test/py/tests/test_fit.py | 41 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 45 insertions(+), 3 deletions(-)


base-commit: af98660d5964864feb70e7a7b5d963725e11c1fd
-- 
2.43.0

