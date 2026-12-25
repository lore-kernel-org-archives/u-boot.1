Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 506AF606A31A
	for <u-boot@archiver.kernel.org>; Fri, 25 Dec 2026 07:53:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=metuXw8M;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ChseiEut
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2DFB840AC5;
	Fri, 25 Dec 2026 07:53:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PsssduVyc0jg; Fri, 25 Dec 2026 07:53:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 7F706406BB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798185205;
	b=T6e2U7DE/s2g00xglIMuuaEuqmkUiCMJLzyCsXKJzj/be2Qd43ibxRsZCnK4bFv4AFQm
	 9ZZoJTBp0Cb/TfzMxv3FrgSZH67Qh/ZfBMDIfPwxB+DFeARGmhLW4RfzpQc7pO78gvDhp
	 8LoEYIeJxzbOkFcIYjb5C28DoQLm09oveTUOmcZI6sw8OA+Rh8saW/OIk3t6LPWfawkT0
	 A3ic0rrS7a7FHbheDI+IvZVR1voS1hhWbnWAJ0GbsyxoSSVPNid3AI0fFmQJk1RDcCvdE
	 swfOlkDW2CU4mLUAHr79N47L7gKxff7DczhblLxJGdJmHSkIcPvGM9xwD9mHegHbFhA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798185205;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=KoQDCzR2iQD5EVsawytUoX+pNvEChJp2oQo7GJls43E=;
	b=YIrxDyDKAF1c6AoIx3BD1UTsbib5oqX0VlYB6h+wZQ5vITaBNKbpYnSn8efO0+DRHE2j
	 e7fk2S8kDW90DlWZjTC6fZo+zhwKBCynKUXdvSy5jZTj2gGvxSim+5Ve0/dOkdmo7JGFF
	 4Bv28PNsTVNAd0GOtZ/AZeqFfhmm09jmGRYfehWxW2XJcYUAQsLe7g1dTgMa5CjKtM8rC
	 l1mtcRiDHiFZt8G+U09uiiTB6nCMe6pASboW7p1xFFSnEF+nHk8pVGEsrdm3i+hhyn8sj
	 jDrZ3A1mmH/DPe8SoxJICOpv6WLt65CCpPFJVjZ9Ufvat5vzP0yD9Ts09aVY4LMpItQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798185205;
	bh=KoQDCzR2iQD5EVsawytUoX+pNvEChJp2oQo7GJls43E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=metuXw8Mt0sSkwepGp/gxTrE5efPaU1B9HEFWO6Pq4FSLzw6+sSFIfIMiR9ir3Lo4
	 BrRUYpdwJX9eDDMv4LiWuH9xlqJnVjRyV4AwMohVNvTv6zdShdXCOuFOS6Z93Lz0Hu
	 eS9rBROVTxh3VTL3t/4OedQ0Se0gBbXItgeA+/Kkr639iTetHS51Fps+duFF/Swy5D
	 pTm8sRHxsNZ1hV4QIhvDFja60TcySW7BN6Eg/9Grfd3TkiuRswX8FNLYa9BP2Vh/lM
	 ON4C7QSs0A9KlmmqxoQ01BsmeF4co9TW9pObLD+PlpWzT/CQUkRG1oJV0yRBsnm5sl
	 82bzjJoSpwcPQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7F706406BB;
	Fri, 25 Dec 2026 07:53:25 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 58E433A4
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 07:53:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3EBCA608E9
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 07:53:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5897w6BFZ00g for <u-boot@lists.u-boot-project.org>;
 Fri, 25 Dec 2026 07:53:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 58F92605DF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=ChseiEut
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 58F92605DF
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 07:53:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1704360E7A;
 Fri, 25 Dec 2026 07:53:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8175E1F000D9;
 Fri, 25 Dec 2026 07:53:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798185201;
 bh=KoQDCzR2iQD5EVsawytUoX+pNvEChJp2oQo7GJls43E=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=ChseiEut9SbYZrIdWZliz/a+k/EbdJWGjJCYb9hqoN9FA3pXb+i1z01fBWFLKwSgZ
 8lRD5RZO1NRGVSjAXgpqBbvQVWYsslHOxm06E11Jl37n401jhqiPkK3t68hwMRj3CG
 FoS6/Q9OP2bpLXNMd7KTj/0fxzYvIMlfQoFhe28gnSpJnnYeAVq2DdyEL2RGCuV3QJ
 Uxi61nDPqH9LesJrzJMdaq5wPA/KNVQtgt9rkwaZOLo1JEE1qt1GFIKiyMY14huzeK
 TA6t80KQ3urhT4ogCPdZEUq8An13EATEl9T4emTa0sSkoFEMNMxth9oINgP83YIUST
 WHEEYNGaMPABg==
From: Yixun Lan <dlan@kernel.org>
Date: Fri, 25 Dec 2026 15:52:30 +0800
Subject: [PATCH 4/6] configs: spacemit: spl: set custom malloc buffer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-05-spacemit-sdhci-com260-v1-4-76fd472c3536@kernel.org>
References: <20261225-05-spacemit-sdhci-com260-v1-0-76fd472c3536@kernel.org>
In-Reply-To: <20261225-05-spacemit-sdhci-com260-v1-0-76fd472c3536@kernel.org>
To: u-boot@lists.u-boot-project.org
Cc: Yao Zi <me@ziyao.cc>, Tim Ouyang <tim609@andestech.com>, 
 Leo Liang <leo.liang@sifive.com>, Tom Rini <trini@konsulko.com>, 
 Guillaume La Roque <glaroque@baylibre.com>, 
 Junhui Liu <junhui.liu@pigmoral.tech>, 
 Julien Stephan <jstephan@baylibre.com>, E Shattow <e@freeshell.de>, 
 Yixun Lan <dlan@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1137; i=dlan@kernel.org;
 h=from:subject:message-id; bh=005LnvOa3M4r8k2emJ0VwTIepF44vVm55Nu/dDVPuYA=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrLiDbNlGpO5OmkiToJvNWTTCogqpHhSZjTEjdY
 N3A7X9rOn6JAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCay4g2xsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+18ahAAjGkjSaZkPTi+yYI783TkqAkuN/UyjCuFf6Fr3AWeliw/MeBzZp7hq
 ErCpySA6yzZ//0fpYG2fiEeaEaik+f2FHJRy45iaMvZ+/pKAoZ11sW+1K1uwPcz2Y851gG6VBRu
 kNLtNaByS9fjo8e1hwqDppvmTmHFBGOgyvQrNpAwBT5Y1L5g3B1Y2dYurGcHlcwzhRIziNJPTpt
 1m24fffFdEH2sPwptYH095kM7DUH9k/oZCQfnoiyaj8RlpByw84V4ZmzSCBBg53tvleotI65+vZ
 neTGRxz8x/yBWAGKDWIoWR+tYj6cFD8681XiCPrNvCEmFJxNYq14S7NnS3CT8760rCfvO3pHoQ6
 NEBAQjvHc3d/O4W45SHVDYThjbkffSVhq/joKhoVzKcnK93iyRmXVXSbL41kNfGNkmbNZnwJ/44
 n0NQNpw3hpnmomu+EseFbyOUO8lLppSu8iSvxeHVhCP1PfExEXAHx5sC9YzTYU1ZpMLmKe/XWhc
 zAThMiPOp54AKe3Q2nNTjcM5Z3j5UlduCWIhUxCuMQC7A0/e1VbzTlBwlIqqHyoKY5fVhMZl8Al
 CXdgLwix+J2POfpygSc/3vO9f0RlmFEnCJ1Y3HuBetshVBug4tbgQJGJaD3YrCxx8Z7g4Iy3Pfj
 eB5+zAq7nufvYCOFXRioBTIKQsaJnI=
X-Developer-Key: i=dlan@kernel.org; a=openpgp;
 fpr=50B03A1A5CBCD33576EF8CD7920C0DBCAABEFD55
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Set dedicated DDR address for SPL malloc buffer, otherwise
got a memory allocation failure due to exceed size limit.

Here is message we see:

 U-Boot SPL 2027.01-rc4-00891-gf150d4836184
 DRAM:  8 GiB
 Trying to boot from MMC1
 alloc space exhausted ptr 8f740 limit 20000
 Aligned buffer alloc failed
 alloc space exhausted ptr 8f800 limit 20000
 Aligned buffer alloc failed
 spl: could not initialize mmc. error: -12

Signed-off-by: Yixun Lan <dlan@kernel.org>
---
 configs/spacemit_k3_defconfig | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/configs/spacemit_k3_defconfig b/configs/spacemit_k3_defconfig
index 9cd84fa9492..04f9dd0124a 100644
--- a/configs/spacemit_k3_defconfig
+++ b/configs/spacemit_k3_defconfig
@@ -41,6 +41,10 @@ CONFIG_SYS_PBSIZE=276
 # CONFIG_BOARD_INIT is not set
 CONFIG_SPL_MAX_SIZE=0x40000
 # CONFIG_SPL_BINMAN_UBOOT_SYMBOLS is not set
+CONFIG_SPL_SYS_MALLOC=y
+CONFIG_SPL_HAS_CUSTOM_MALLOC_START=y
+CONFIG_SPL_CUSTOM_SYS_MALLOC_ADDR=0x102400000
+CONFIG_SPL_SYS_MALLOC_SIZE=0x200000
 CONFIG_SPL_I2C=y
 CONFIG_SPL_DM_SPI_FLASH=y
 CONFIG_SPL_DM_RESET=y

-- 
2.56.1

