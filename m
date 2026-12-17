Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF6ED606A336
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 17:41:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=tyWg5pYK;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=Tk6j0Blo
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9329C4113B;
	Thu, 17 Dec 2026 17:41:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UFN7s5pgJAQ9; Thu, 17 Dec 2026 17:41:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A7C4841105
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797529270;
	b=X3UZG9MN296XNqUvFOtJbIFW73uuTE/AFWiArTBPT9xR8SH30Z5qZnyQcnpCell/6jY3
	 6ABO/DNwQ+Xcm06esMCbMi6tDWuc+ppQFXOiw2AYl1ytVC3K1u2HmqpY0jjc5GwfsnZEL
	 +odKyf5zQC3lmL8EGxh/UrvfkARWZybyO3Wt4f52M2iK1lW0EQrNxZxQW4S1u974H7+60
	 5ZZQoIw5DRdgQsPvErWSGgNK46Vb4RtLoo6rfFZIOkrasB5hIvEU6VBUGYlCtrl8tGC8M
	 8k9/a0cnkasHHA60UKLsSZwf+lC65QOqXKLPL354u3dd1/rFQP2FOQq/JKKlQX+9S7Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797529270;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=YAhPy/CqBZOv1/pVy2mtyXhrYK6LSnUmSNM9nz8DPS8=;
	b=noc5sfRsMcYRX/3AM5WFbTR8aEucvwmCaOOayg6IDiTLEPVV+cx9q/RndUesBuVhhpMU
	 JeKZkP6lSAhxshhn+OGaD4egpCu46JkSrnib+T6nOYUKtRCUFoq+0Myf/99EYto3Epp+F
	 LR5PzkwM/OO8xLr2QlNeCaG8wwYiw9WbJC/J7d150GmE8YNygzJHnTWDgWE/bxadBLM+U
	 1DliY/gGM4hYjQefXJcBMhiyoBgDRJmbRI/Zsa7ccAYyuTf/jMpjF9E7fa/gce/wS/1z/
	 BVjIHQ1f+SThloFztrFGENDNc59SJ/+fYifrrjJ39gooXG3ndX9SO+KRV6ETqDBefYg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797529270;
	bh=YAhPy/CqBZOv1/pVy2mtyXhrYK6LSnUmSNM9nz8DPS8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tyWg5pYK+MIhLT23AAahB3FDeQ1tTnEPmN7RtoVWFx0GyQWwjt4aoElQzekm1ytdl
	 fabpIa8xD3V+3ahW6QmU9xjUMFmrTH/9zCoRdTKcZF8U3Kvg1/vhGbqb16CoVanQTo
	 qn2rtOJIMmCqe+g2iH9BTGUe0nslVHgPbbdpPZP4SOa5K9G4LOLQ5YMkeu3gZHeeDw
	 8kpYxDpQO39xiCGsB/Alh+Ew7zS/9G+QeXQoXyOAmc5/k/ES2RMIMDue2Q1bjCP8KN
	 uhNRflVL9UDD5uWD/ccbx4Ichmw0rOURSni1bmGT9oimGHuZSPuqjU7BmJvx7/vtU6
	 WkZZkSv2C3TrQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A7C4841105;
	Thu, 17 Dec 2026 17:41:10 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A9350E5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:41:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8E6F340160
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:41:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UH7ATTmxF-eE for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 17:41:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 89AEA4015E
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:1600:19:5550::8fac"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:1600:19:5550::8fac; helo=smtp-8fac.mail.infomaniak.ch;
 envelope-from=foss+uboot@0leil.net; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net
 header.a=rsa-sha256 header.s=20231125 header.b=Tk6j0Blo
Received: from smtp-8fac.mail.infomaniak.ch (smtp-8fac.mail.infomaniak.ch
 [IPv6:2001:1600:19:5550::8fac])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 89AEA4015E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:41:00 +0000 (UTC)
Received: from smtp-3-0000.mail.infomaniak.ch (smtp-3-0000.mail.infomaniak.ch
 [10.4.36.107])
 by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jqykL09t6z1Bpx;
 Thu, 17 Dec 2026 18:40:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1797529257;
 bh=YAhPy/CqBZOv1/pVy2mtyXhrYK6LSnUmSNM9nz8DPS8=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=Tk6j0Blo1ruwXrB56aioyhLvss5E8cisoM8bB0wdWIe7u36TME9Lt14zzCkpVcB+F
 MhcUjE9fMPJvvhT+8VEHmU6gsFg48n1IlBXZWxSr5in0vyG2X4mF7WEdeqcDvuB2+u
 4h7SLnif0PUTyyIbLg4w0y3HHb4BiDzz9AvdX0YKPizBwozQYrRb9nGroK1kf9ik7M
 MjrJRdOTyhm4kVO1sv9btsM0GTRWL6n/0DKBtKm+1DnhFxskPcXr5/p522lAwqxyad
 v/iSXaXZOmxb4OQDtadX8rQiOvX3X6ChNqq5Ny2198XgkJ/uPUGaRiYG6054QP6dCu
 PkIfMS052rbOQ==
Received: from unknown by smtp-3-0000.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jqykJ4PLgzcbR; Thu, 17 Dec 2026 18:40:56 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Thu, 17 Dec 2026 18:40:32 +0100
Subject: [PATCH next RFC 7/7] Add pkcs11-provider package to build dependencies
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-openssl-providers-v1-7-c507643fc201@cherry.de>
References: <20261217-openssl-providers-v1-0-c507643fc201@cherry.de>
In-Reply-To: <20261217-openssl-providers-v1-0-c507643fc201@cherry.de>
To: u-boot@lists.u-boot-project.org
Cc: Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 Tom Rini <trini@konsulko.com>, James Hilliard <james.hilliard1@gmail.com>, 
 Aristo Chen <aristo.chen@canonical.com>, Eddie Kovsky <ekovsky@redhat.com>, 
 Suraj Kakade <suraj.hanumantkakade@amd.com>, Yao Zi <me@ziyao.cc>, 
 Massimo Pegorer <massimo.pegorer+oss@gmail.com>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>, Greg Malysa <malysagreg@gmail.com>, 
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Eddie Kovsky <ekovsky@redhat.com>

This package is needed to use PKCS11 provider with OpenSSL >= 3.0 and is
necessary for testing signing FITs in binman test suite.

Signed-off-by: Eddie Kovsky <ekovsky@redhat.com>
[reword commit log to mention it only applies to PKCS11 provider and
 that it's needed in binman test suite]
Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
 doc/build/gcc.rst       | 4 ++--
 tools/docker/Dockerfile | 1 +
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/doc/build/gcc.rst b/doc/build/gcc.rst
index 16afe292899b..7917d3a43e5b 100644
--- a/doc/build/gcc.rst
+++ b/doc/build/gcc.rst
@@ -28,8 +28,8 @@ Depending on the build targets further packages maybe needed
 
     sudo apt-get install bc bison build-essential coccinelle \
       device-tree-compiler dfu-util efitools flex gdisk graphviz imagemagick \
-      libgnutls28-dev libguestfs-tools libncurses-dev \
-      libpython3-dev libsdl2-dev libssl-dev lz4 lzma lzma-alone openssl \
+      libgnutls28-dev libguestfs-tools libncurses-dev libpython3-dev \
+      libsdl2-dev libssl-dev lz4 lzma lzma-alone openssl pkcs11-provider \
       pkg-config python3 python3-asteval python3-coverage python3-filelock \
       python3-pkg-resources python3-pycryptodome python3-pyelftools \
       python3-pytest python3-pytest-xdist python3-sphinxcontrib.apidoc \
diff --git a/tools/docker/Dockerfile b/tools/docker/Dockerfile
index e666714f0490..22a328fb2852 100644
--- a/tools/docker/Dockerfile
+++ b/tools/docker/Dockerfile
@@ -122,6 +122,7 @@ RUN --mount=type=cache,target=/var/cache/apt,sharing=locked \
 	openssl \
 	picocom \
 	parted \
+	pkcs11-provider \
 	pkg-config \
 	python-is-python3 \
 	python3 \

-- 
2.56.1

