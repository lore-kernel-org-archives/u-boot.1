Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C9A5606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 19:12:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=on0pG1Iy;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=BqK7Fnpd
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0A4C540E99;
	Fri,  4 Dec 2026 19:12:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9giQCwSqSoqc; Fri,  4 Dec 2026 19:12:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5344F40E9C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796411575;
	b=pNhxVWeecjAYqbD0HHJ+AtQye1GS48kkoWkp1LMScJ5VPVv7MgXHH8o6r50tDNHJu+CO
	 +NK7secHPRDOSnR0IQyAHiEm/1us3+EVM/Zt17WmoDABdXVKiXOs6s2fyh3oYrVi0KXIX
	 wBNHowRlHE+cWnj3Wnda6t9GjqSOG4he8A9O2xDIkOdX2+PhVJcL175JUeCNPW1pUW/9C
	 Y4QzTunU3KlFDxhJmwCuFYYC/7oK3t3RnVdjyEpxwTpkZCWq/4di2gZUB6B/N+eHDiwLQ
	 nQyhesunlKX5B7mkiG5xFh2Z+sqIHDGxFBM6hYtIGhtEfw/SHeHYuF60QR6Nv5cY4bg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796411575;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=9JXK1UUGcbZdyEYfdWyPbRvFKE718cIvrl8oq5tRiKA=;
	b=NUspgfnlFY3MNQBMlRVY1r2znxl14IcxHyDWSoJn8MdCRfUqKgjp/igCmEi/qbbfzd6E
	 mhKTbXII/8f989MMojfDDuuXfuWMuXj1odcl8eERQ0T6MgtITsdBRnBNLyse5GC5EOc1E
	 z+uLWX/jCLphK2IX062xdlCw5yZ5lr8t6DEtBY/dybJ/etaEpLLiWEzIlAGM5liL3lS52
	 oPj8O7FWj8B29GmnqsSI2smxkLyRm42VNJ1YnDxrXra7yd0hIIEU9Q61txgzr3ROfN/l8
	 9nTX/1TF3Z03A+RG/HN1TMxm/jZ3TfpLKzn1T7iAxIJvePausgpVFghtefRED08s7oQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796411575;
	bh=9JXK1UUGcbZdyEYfdWyPbRvFKE718cIvrl8oq5tRiKA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=on0pG1IyF9su4A/rFJ352WnBZbrPPJvzbBm3zHgdOo+40h6H4RbYkZ0wVziohA8yb
	 JuWaaZW0fTDTfB7XOytqZMv+JSKSVk0tiqw3PxTE/ZC2im0eC2xjqon0wprzuab1ne
	 bxcHst4WF7DzNC0j9rJnOHdXoRm0ub8mc+97WcU7uAW52wD398aysZAawlrGOXtEfe
	 2fyNuHaD9scsgUB594iOKqWAnRVJdFfB/xib4cTXNfX4HdzyCFsYpcDHdW3LxlUJuc
	 JlJc7dRVtKFASjfwaiP8OYDYtxDLA0Bviib00z5xpGdyND16OuOJ5G2nqpLBScLg8+
	 W7kFK6yUPvgUA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5344F40E9C;
	Fri,  4 Dec 2026 19:12:55 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 093B7158
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 19:12:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E2FC460679
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 19:12:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rYPDwnwflsev for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 19:12:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E265B6067A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=84.16.66.171
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=84.16.66.171;
 helo=smtp-42ab.mail.infomaniak.ch; envelope-from=foss+uboot@0leil.net;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net
 header.a=rsa-sha256 header.s=20231125 header.b=BqK7Fnpd
Received: from smtp-42ab.mail.infomaniak.ch (smtp-42ab.mail.infomaniak.ch
 [84.16.66.171])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E265B6067A
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 19:12:49 +0000 (UTC)
Received: from smtp-4-0000.mail.infomaniak.ch (smtp-4-0000.mail.infomaniak.ch
 [10.7.10.107])
 by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jh1NH4sWmzWdD
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 20:12:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796411567;
 bh=9JXK1UUGcbZdyEYfdWyPbRvFKE718cIvrl8oq5tRiKA=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=BqK7FnpdSa+cBqilZ6Rfa+MVSIrIXcFKVNiQ7qcLrfux7pi+cxtzY0qkFSamrnjsi
 CDlNSkZw2OZ0yfquU5KmMZW7KfDuv3wXRIn8oHw7PidQ8deNLB38HnNOG7hzT/WVuh
 vJFPfWPvxPBPdiFxKyP5KNNrjisfGnCbEYBMtQqXIMmoiwiMqLG64lp2Y4PqIfBwq0
 UMs/uA2ehSxyWKk9Nu1Ku/m9fDjuS7tEOfi7B+Z3gmfHePxSic8YwgfznF5hEdfcaK
 A+9TpY5m0YK6qr1lcd6PE44STXmHM37QyCYSm8JCiJZUPS++DR/LbMBMlE4zJ1u0v+
 AISpRaxoYfmOw==
Received: from unknown by smtp-4-0000.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jh1NG5DmnzsqJ; Fri,  4 Dec 2026 20:12:46 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Fri, 04 Dec 2026 20:12:28 +0100
Subject: [PATCH 2/4] CI: Dockerfile: add zstd
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-ci-skip-fewer-tests-v1-2-73888fc35b8d@cherry.de>
References: <20261204-ci-skip-fewer-tests-v1-0-73888fc35b8d@cherry.de>
In-Reply-To: <20261204-ci-skip-fewer-tests-v1-0-73888fc35b8d@cherry.de>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Yao Zi <me@ziyao.cc>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>
X-Mailer: b4 0.17-dev
X-Infomaniak-Routing: alpha
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Quentin Schulz <quentin.schulz@cherry.de>

zstd is required for the binman test suite, though
./tools/binman/binman tool -f missing
will download it as part of the CI.

It is also required for test_fit_kernel_noload_decomp_zstd_hdr_sized
test in test/py/tests/test_fit.py, and this one is currently skipped in
CI unless zstd is actually present in the container image.

Add zstd to the container image to stop skipping tests in test/py.

Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
 tools/docker/Dockerfile | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tools/docker/Dockerfile b/tools/docker/Dockerfile
index 598c0688ae8e..e1517a448d66 100644
--- a/tools/docker/Dockerfile
+++ b/tools/docker/Dockerfile
@@ -152,7 +152,8 @@ RUN --mount=type=cache,target=/var/cache/apt,sharing=locked \
 	vboot-utils \
 	xilinx-bootgen \
 	xxd \
-	zip
+	zip \
+	zstd
 
 # Build GRUB UEFI targets for ARM & RISC-V, 32-bit and 64-bit, and LoongArch
 # 64-bit

-- 
2.56.1

