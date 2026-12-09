Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EF3C606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:54:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iBD3PG5i;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iJ02OHdT
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3B6CE81121;
	Wed,  9 Dec 2026 16:54:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id I8CdVH5HL-cA; Wed,  9 Dec 2026 16:54:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DB532809EB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796835261;
	b=SI2GbxxRn0SbE3fkrAvL19SJh9GwrwfEWZUoA+Z4Kv3pTq7qPMmbCyL2TBJTXPMqfttL
	 2Pg/+yksNFrBe7wqQdv/m0r4Daz+KYq2hR9fr7O6zrPXB5TIPbiMcwDr4ffabeevCiym1
	 3k+vJjo40KG2PsWxw4LiZiyijVjgPcVrwUIXSiXPjGSclKhb9WuwjXQheUCE6ABMvzXal
	 zAx9cDuwzsMV83tfDSU8l2a+NHLFkGjmCR3cICmkV2DwffExT/vP+HtyV2UtPy/mhrbDG
	 DcL2UpJV2KgQKRcGBrj600zO0chFCbK+NQMzNVuN989hyEwszHLtVZ8nTh735DimOsA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796835261;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-Envelope-To:
	 DKIM-Signature:X-Envelope-To:Received:X-Mizu-Trace-ID:X-Migadu-Flow:
	 Date:From:To:CC:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ATDU9Ye1h4LHzc/kqTNg3+qTrQMz0oqYde7NQQlPFcg=;
	b=Y46vKd6BvpH1siE758opNq4g9nCvzGM/RibR1iQPoNZuzvFQyI3fFie9RO6WKZoj4qbt
	 pSTeIEdR2cqMxxTD+35kKc+49+8eH1b2INV5wRiTyh8cn9Z3RLwpJOmtS7Z7wqXtPnisZ
	 y5GkJEcoeOlj0+HxUY0Io3VwFXQ08cesl8f0lnwJDeSovhPi9jVmwtWfiPe4gXI/cP1Y1
	 pTX/js49LwAP36v8txwZJMocpumYgkKwRGh9LazX1m1iBsc7fUYbBOsuoE3RvxG46yk1q
	 iddkezbQ5aCEexwTh1FchmJ82Sj8+5kofwwCoV1Mk00Cr+HI16q5UxIEGvCdmQr6kdg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796835261;
	bh=ATDU9Ye1h4LHzc/kqTNg3+qTrQMz0oqYde7NQQlPFcg=;
	h=Date:From:To:CC:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iBD3PG5i9IEb7ig0CyUIY9le0fck7HO/zEV3XErZ5n2vQxMXju5ValoABEoVN40cg
	 7o9Pvm7bQyDlAMRqJxIz3GjKF740RHNaDA4lurAPnytaLXAR5tHiNhtiDyc8sfrecc
	 sDs/cJnV+VI+3+Uy4qTB6+vBb1FonFX/BJ7EtvcwrnHf3YoSL50QEGGMssIlH+9zuJ
	 3wi8lfydAxiE5khTR7EXBJf2kIgzcDavA+bF/Rts4VS550vI6iw+v6MQWlvLCdPK0+
	 eOQPQDFnIwMvopZLgvn/KORQiFn3tufXVT4eWz64Y30EkE6eKwMnYPB1/XWluujJ6R
	 Iqjv0p8UPJu7Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DB532809EB;
	Wed,  9 Dec 2026 16:54:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A2A391C6
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:54:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8952F606CF
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:54:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RgI_6FtBfQLc for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:54:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DD5AA60685
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:41d0:1004:224b::9e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:41d0:1004:224b::9e; helo=mta0.migadu.com;
 envelope-from=bradley.morgan@linux.dev; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=iJ02OHdT
Received: from mta0.migadu.com (out-158.mta0.migadu.com
 [IPv6:2001:41d0:1004:224b::9e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DD5AA60685
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:54:15 +0000 (UTC)
X-Envelope-To: u-boot@lists.u-boot-project.org
DKIM-Signature: a=rsa-sha256; bh=c/Oz0A7f8nbSY8FDqtEUEtOTMzljp3aOhPQxQ+G+Uco=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796835252; v=1; x=1797440052;
 b=iJ02OHdT1q0I3phOTubaBmneFFS9GTYSC1tY4AZHAElfVR7/dNBiLUGxk5MVySf5zacZzCLL
 1CYxr2FNGIN/UgA4LtN9jZppy3Aged3Hpr+KEghZv7ctgSmDkgH//lOp1GCQElLZinwtcEUeYa1
 Vlh2CHdB9taQqIXtcN1BI6Ps=
X-Envelope-To: u-boot@lists.u-boot-project.org
Received: by smtp.migadu.com with ESMTPS id 6aa3de7e257f5a5d;
 Wed, 09 Dec 2026 16:54:11 +0000
X-Mizu-Trace-ID: 6aa3de7e257f5a5d
X-Migadu-Flow: FLOW_OUT
Date: Wed, 09 Dec 2026 16:54:08 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Tom Rini <trini@konsulko.com>, Bradley Morgan <bradley.morgan@linux.dev>
CC: u-boot@lists.u-boot-project.org, Christophe Leroy <cleroy@kernel.org>,
 hs@nabladev.com
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH=5D_powerpc=3A_bootm=3A_propagate?=
 =?US-ASCII?Q?_cmdline_and_bd=5Ft_allocation_failures?=
In-Reply-To: <20261202193101.353433-1-bradley.morgan@linux.dev>
References: <20261202193101.353433-1-bradley.morgan@linux.dev>
Message-ID: <56FAA915-37CE-4353-99F7-0F54996F97F2@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2 December 2026 19:31:01 GMT, Bradley Morgan <bradley.morgan@linux.dev>
wrote:
>do_bootm_linux() ignores the return value from boot_cmdline_linux()
>and boot_bd_t_linux(). If either allocation fails, bootm still jumps
>to the kernel with a NULL command line or board info pointer, which
>turns a clean allocation failure into a kernel fault with no useful
>diagnostic.
>
>Return the error to bootm instead.
>

+CC heiko.

Last call for review before merge

>Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
>---
> arch/powerpc/lib/bootm.c | 12 ++++--------
> 1 file changed, 4 insertions(+), 8 deletions(-)
>diff --git a/arch/powerpc/lib/bootm.c b/arch/powerpc/lib/bootm.c
>index 9b0ce9c4b81..5c3f5fb805c 100644
>--- a/arch/powerpc/lib/bootm.c
>+++ b/arch/powerpc/lib/bootm.c
>@@ -179,15 +179,11 @@ int do_bootm_linux(int flag, struct bootm_info *bmi)
> 	struct bootm_headers *images = bmi->images;
> 	int	ret;
> 
>-	if (flag & BOOTM_STATE_OS_CMDLINE) {
>-		boot_cmdline_linux(images);
>-		return 0;
>-	}
>+	if (flag & BOOTM_STATE_OS_CMDLINE)
>+		return boot_cmdline_linux(images);
> 
>-	if (flag & BOOTM_STATE_OS_BD_T) {
>-		boot_bd_t_linux(images);
>-		return 0;
>-	}
>+	if (flag & BOOTM_STATE_OS_BD_T)
>+		return boot_bd_t_linux(images);
> 
> 	if (flag & BOOTM_STATE_OS_PREP) {
> 		boot_prep_linux(images);
>

--- Thanks!
