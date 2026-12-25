Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 926B7606A31A
	for <u-boot@archiver.kernel.org>; Fri, 25 Dec 2026 14:30:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=q9ZUqGvR;
	dkim=pass (2048-bit key) header.d=sigxcpu.org header.i=@sigxcpu.org header.a=rsa-sha256 header.s=2024 header.b=u7GYyjJv
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2519C60651;
	Fri, 25 Dec 2026 14:30:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TPLTFYZQTvqH; Fri, 25 Dec 2026 14:30:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 04C8160659
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798209056;
	b=WjBQH1hTZkH34u6oYVaxkON4UbwZ+vidxlnce5Ydy7UJIK0+ipzgMKHxI0fssNa6bgWR
	 QMzcnVZMy/o7e3YmDVKGD2A/OFCMoMoRBC3BSZeeB8Nobqt4w/mowKxi3vqjDcFP+lBVB
	 sUWXys2lMropEzQBPIH8ARqGQHXgqypgAYU9SovYcfZf2fGj6u42Es4m+CCpf4lvjjDt1
	 36ICqlk0tlIYy6xD0B6P/mVGhu9NJnEZxafRma8qjMUisXLOV7faT1VzxSJv7R+i9cF4E
	 l1MM1mKmfBThqntdnzV+XOwER6oNUUewJEtshqWC63xWWyTBEA0YhHqAnFPDtv6u5nQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798209056;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=627CQRpBRRGcOGPCnkZgRvMUirQcELOsjjxtLTvPkeA=;
	b=ZP/r+IExWwTMdVk9Q7y8dWLUdA7Nce9U1KJmI43pOz4Zd7c4gu6EZ2luXXMaSDi9vMDg
	 isd+0GP1lgS0gb22nFUieZ/W7Ub9a4+mxMms2j+wdxSrLkA1MR6xIh9M5PmDcd0MRh58i
	 BtaGVHVuu2lDSDoQbZAZ0SfNv7dyW6GH/k9B4ryYUKWFYxvn9cCHEOHuW7VA1wiKOVXgb
	 HytbeUscdwL2XH2PhIkIBfqHoSZnq2rpUEb5IPkW6DHUAzAsypRmkIEJtlXs9VivNKM5k
	 q/RsI8IZiir/64VbBEkSMN+DuNLs0cu2EhFx0QPFsqnMaZeJekCji7AwE0uGzL2dq5A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798209056;
	bh=627CQRpBRRGcOGPCnkZgRvMUirQcELOsjjxtLTvPkeA=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=q9ZUqGvRXPFRnj3gsmpE99yABHHE8MnBdFaCbu3SomPz1ydY0jsJqBvtVoIIrgHvD
	 8FHZ2TL+agNiSbu7BbFaj9Gz6PI5vEbiYfVzb2D/HNGNFVSDQy2BTXRTRKs/eTDz0P
	 ImxFGoB6cy2Rn0uvO7VIcvvdnlqpn6yUVfIgQOQJcb1RUqhL21EH5d/edoTgLLLF/a
	 b3R5xmb0gYO+1ud21TwQyD42k50uuSO+oMheyjuQSKl7rQCHSWiMVz8VrXaEZQKz5f
	 eXRwscuTNyREcdBt7Vnvvcq/0FXgaglGF9KL+QWFe3POlvHecHgFXCyk1b3QBnKKJo
	 4Ax7fIxquAHQA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 04C8160659;
	Fri, 25 Dec 2026 14:30:56 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C72693C4
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 13:22:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AD3A680E1C
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 13:22:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fOAyFtGrECSO for <u-boot@lists.u-boot-project.org>;
 Fri, 25 Dec 2026 13:22:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5867580DFA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=24.134.29.49
X-Greylist: delayed 97 seconds by postgrey-1.37 at util1.osuosl.org;
 Fri, 25 Dec 2026 13:22:37 UTC
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=sigxcpu.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=sigxcpu.org header.i=@sigxcpu.org header.a=rsa-sha256
 header.s=2024 header.b=u7GYyjJv
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=24.134.29.49;
 helo=honk.sigxcpu.org; envelope-from=agx@sigxcpu.org; receiver=<UNKNOWN> 
Received: from honk.sigxcpu.org (honk.sigxcpu.org [24.134.29.49])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5867580DFA
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 13:22:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by honk.sigxcpu.org (Postfix) with ESMTP id 8DA9EFB04;
 Fri, 25 Dec 2026 14:22:34 +0100 (CET)
Received: from honk.sigxcpu.org ([127.0.0.1])
 by localhost (honk.sigxcpu.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CA-uZ1vqqjpB; Fri, 25 Dec 2026 14:22:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=sigxcpu.org; s=2024;
 t=1798204953; bh=Zq0raoMxpb68FWmhDzulZlUA1pb1t3mEv3jGd8zPboU=;
 h=From:Date:Subject:To:Cc:From;
 b=u7GYyjJvBQrnRebBO5evt/n4XrT+ipakvIlIBE/30kw+EdNN5FFtGlp0YNlaG93Gs
 v7kCw8/pU/t4x0R0FPjPCs8mDQmfZY/QZdhWDhL2dxFwAGIq5sBEvsklxRgm1NtxMD
 P+oTBaM9kvnwqfessULAs9AzhmzKLBjYCjFLhbQAd4scGBHBwY0InGHUyyLWWPH8Hf
 bNW5MfJF5T464BL1ZI4epmv3pdf4Rx0tnryLdCGbcqunGaF5/ZDxhMc/Wsj06q/Mpi
 38WGke3NXpxiH5GtzDif2XSpwxiqNAosrRQckVqo9HSplHIGQhXHtLbY6kH2jrbPsR
 SF3tfg42mHPnQ==
From: =?utf-8?q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>
Date: Fri, 25 Dec 2026 14:22:11 +0100
Subject: [PATCH] fs: fat: Preserve case when renaming files
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261225-fat-case-rename-v1-1-7035c8ae8448@sigxcpu.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMywqDMBBG4VeRWTtgQr3QVxEXMf7WERolY0tBf
 HejXX6Lc3ZSRIHSM9sp4isqS0gweUZ+cuEFliGZbGErY23Jo9vYOwVHBPcGm6YuTTPgUfmeUrV
 GjPK7j233t376GX67NnQcJycwJ5BzAAAA
X-Change-ID: 20261225-fat-case-rename-187518de46cb
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Gabriel Dalimonte <gabriel.dalimonte@gmail.com>, petr.hodina@protonmail.com, 
 =?utf-8?q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1078; i=agx@sigxcpu.org;
 h=from:subject:message-id; bh=Zq0raoMxpb68FWmhDzulZlUA1pb1t3mEv3jGd8zPboU=;
 b=LS0tLS1CRUdJTiBQR1AgTUVTU0FHRS0tLS0tCgpvd0VCYlFLUy9aQU5Bd0FJQVNXL2hsSksvT
 UhqQWNzbVlnQnJMbTRVUmMwb0VoaWpKUVExcUJjc0ZDYWJBL2E1CmF0MnJGcGNtb1F5cDdTMEZi
 MlNKQWpNRUFBRUlBQjBXSVFSajlzemZsaUtkQ1NocktzTWx2NFpTU3Z6QjR3VUMKYXk1dUZBQUt
 DUkFsdjRaU1N2ekI0OHM1RC93TXVzRWJXL3BrRDN1ZkRXa1g3VldOSjNUTmxhL3pIZjE1M3h2Vw
 pERk9pZGpZSVhzSkU3Wmx0cEZWckh2cEJ0SitPMUcyZ3drOTJXY1NnSFBkazhxanBBS3FKaHRQS
 UUzN0hBY1VwCkYvNnVqemkvVFMvYTY2ZXE0QXhVOWtKTGlpZC80Z2lqWjcwWCtsODM2a2RURW9T
 Q1U5ZHd5SWdGRHBEM0R1djgKVFpGMzVqc2xIM2EvRGdoVEo3Rm1tZkJvYzhNSzRJc0JtekVJQUR
 wU0lsKzNHQVNjSjc5M0pFb0p4TTJ1VHNDTAp0NkdpVE0yVnozUGE0a1liTHRPWWdhUmQzU1UvM0
 0xZWlnVmtqbkM3L1hiN29HV0JnMWhmYnVPbW5WUkFOZ3ZoCjlOUFBqdlBVbU9FMENjU21CSVhrN
 DZjQy8yR0FWSnc3OVpwTXZPL2pvYzZiUkJuWlIydUUwZ2NqNmx1YkEvOE4KL2t1MXF2SGVkQVpt
 MW9XdWozVjVmczN5OXY5V1IxYTArVXAzN0RkM3NwRWtiUjNVZzNXVVNoZktmUU1EYnp4ZgorWHZ
 mVEhBY2pQcndSYWVEdG9naHJEOG93c2xISXRLMW1lTHlWV3BWV2d2OTZoWVUxaGxzUVRacWNjeG
 VmSHNECi90Z1kyOTYxRzZrY0FsbkM5ZTZ0QXB4S2kwdzBkVnpnZjRMQXNKUDE5eTdtR1NjQm5YV
 TZ6MnorZURHeFFjY3QKdC9EY1VpUkRZbElHNHltUmd3cExucU8xVm9RUDVncXlManprWWNZWFBy
 MUdlTU95VTUrcTVmSDl4ZTdZakx3RQpsSEw5QWU0cEVZWmZPV05XZHlQV0lvR3l5ZDAwSWpKY1h
 mTTB6cVp5MHl0NjJleTBsci9JS3laK05IUmpzSUZCCjZyMnZTdz09Cj05QTRnCi0tLS0tRU5EIF
 BHUCBNRVNTQUdFLS0tLS0K
X-Developer-Key: i=agx@sigxcpu.org; a=openpgp;
 fpr=0DB3932762F78E592F6522AFBB5A2C77584122D3
X-Mailman-Approved-At: Fri, 25 Dec 2026 14:30:44 +0000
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

Currently fat_rename() uses the lower cased name to create the new
directory entry thus losing information.

This fixes the case where systemd-boot renames boot entries for failure
counting for us. We then end up correctly with BengalOS_1_arm64+2-1.efi
rather than bengalos_1_arm64+2-1.efi on the ESP partition.

Signed-off-by: Guido Günther <agx@sigxcpu.org>
---
 fs/fat/fat_write.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/fat/fat_write.c b/fs/fat/fat_write.c
index a1d28b4e305..baa98212b70 100644
--- a/fs/fat/fat_write.c
+++ b/fs/fat/fat_write.c
@@ -2122,7 +2122,7 @@ int fat_rename(const char *old_path, const char *new_path)
 		if (ret)
 			goto exit;
 
-		ret = create_link(new_itr, l_new_basename, old_clust,
+		ret = create_link(new_itr, new_basename, old_clust,
 				  old_itr->dent->size,
 				  old_itr->dent->attr | ATTR_ARCH);
 		if (ret)

---
base-commit: f97bb5c1ad78e95856917b92c7270c82d4b11e21
change-id: 20261225-fat-case-rename-187518de46cb

Best regards,
--  
Guido Günther <agx@sigxcpu.org>

