Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD318606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 10:05:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VBL/DzLB;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZB4YWbda
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7887040511;
	Tue,  8 Dec 2026 10:05:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id goG0qcS7KuX7; Tue,  8 Dec 2026 10:05:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A012C4056E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796724323;
	b=YBIlhV5iLMgbNeP4xHPDDbbKtzjGj7DyvPFyVTN/DL/Ek5cwlKo6HNE/2qxhEsmI67jY
	 xJa+oi9DU4+5epWINLA4T0L7Ngm6dTAEiND8Qtd00G7O4wluNnQ2hwvFkLT1jIqRkgfK6
	 MUAExmO9ni/suLcj1kDeV7Zvu17iULDWYSMzwDpfz4UMvvd0h1lJYNhuNhHauBoxtszBu
	 MOfe8fwW/KtDFRyXlnzRn2XGD7SjcBIuPAmV5NMKw1c5KIZ/knpapeQuWfGP+TFVoFuOl
	 sPbSsQQ+JnnP2MI19TmsEUhZAYjpUvgBO2RXDdmfckPOBr5vf2dzFyti75hIvIGfFKg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796724323;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=3DgbfYoeb/XQTBPjRUh9HfJfbeXRP92mMmqpkeVFBmk=;
	b=aE6caEmQpcBBkW3sEklOcBjIkoL7DmZmUjz/t/9e3rUQPkxCGESA5ypr4FNawt0NizSZ
	 p3M87fy/UnHN52hQ9IqoaBlJq9LbP2LfBvRSwm91FLE9TW7XPJD8XguEzxnGq2VGtJHlx
	 Kymfppw6nWaOJRQMzbhPlyHJgmraNFFBAnFvJwnhJRJFBhZy1HHp8ax9Wgl8VCORJBccx
	 w/RnMXzHDv4bo8sILdps3U16CMDxwFEnQleB+NSmpyJqR5+a9z81YZbudH5DNlJk32ZAL
	 hQfzXg1tMyGzkFcWvX4zHrS20CgCy+XlEUoJGi+3iCL0F4FUjPfWJPsFZOqJB+3Knjw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZB4YWbda;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796724323;
	bh=3DgbfYoeb/XQTBPjRUh9HfJfbeXRP92mMmqpkeVFBmk=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=VBL/DzLB9L+KElDaHwUYF/p3q0BMQBDvJj35U+V1nAvii1AfSt/HiOBPI4dgqKdVC
	 3yOgiOJrixrSRauUVRGTsS4i9RZALw9abDBoHUkCJdFM8iuCSfgus8dpgCEK80nkxs
	 zpLiRewxa7aKIsN0zUaFRG6gyj+Ho76T6shXQy/KTXNyzxQ/fjsIOn+jC/HHJS1AsO
	 5AY8BJFfGCBNIbU+ORLCKXWeCH0E45f9aCJ3tbOCUv3xehZTrJKXrPL9sKS6AKABL6
	 FEwGkxJrFkUieOWsuirm/jNbZa6WB0DkFunnebQtPSms0a5o2qfMI8fPNzvujko05U
	 SOPJZafBhXcMQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A012C4056E;
	Tue,  8 Dec 2026 10:05:23 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 008012BD
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 10:05:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DB0B54056E
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 10:05:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h6IIOEDVWWb6 for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 10:05:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C775740511
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=ZB4YWbda
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C775740511
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 10:05:20 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bbcb9bccf6so4507585e9.1
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 02:05:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796724319; x=1797329119;
 darn=lists.u-boot-project.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=3DgbfYoeb/XQTBPjRUh9HfJfbeXRP92mMmqpkeVFBmk=;
 b=ZB4YWbdaq3O/oyGeVND4btgKGWbRKp1gacqLt1e6yqTjomQlkhWoXRVIvKKe3GRj4o
 CkXtShXl0pVt6R+VNRFdkRn4A5EATeliUPuKEfosd7TNPLZj9wLJFy3cDHzzeCbwCYgX
 qCLy2lW3TBTwgRT1NriqVDWogCOqOq3zMO5AYqFLVujEwxYYYrLEVDnebbdBmV8jxC3R
 2baYNNglGj9Yf2BdYplmCDWRbVP9I9q4duYFqsbQhZ7cl/KQ3FOMqkEyn7KIhARwve2g
 yi8SgVjKTje0/nZcBVXhcVIFwtvrgM3gTahxL2X6LPUTvlHcAgHPweTk+zp/J81MYbT6
 bALg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796724319; x=1797329119;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=3DgbfYoeb/XQTBPjRUh9HfJfbeXRP92mMmqpkeVFBmk=;
 b=d9huYcfmHS743mbiz7cgNh8O7Es0pzdy76P6qfJXdU5o+sSqIFPqHKTEtcjrMq8ugT
 hbP5gTWvfMzBqDnq7woGuFtSMCWnAmEkbYcGRQyODl0JxZx1b+96cHegqg+sRV7IuqSO
 DHMxCDrvfqjmk7ZMiU/syNGOFhtZrAO1WAwY9vfPSOgE+XLl2o9f8HXvMhj2hW8XFFvq
 SGJpL13devhDyb9SYv8h8rzTffWMMRGsgQu4ZjbJhz399fmf+E0aFD4Du+wDnPWTqV55
 /Vqa+pGbpb7eD3zMszdVAjr0jQP9/o9btZy9xGGNWajS2xjNQJ/BsCu61yDa3kixsA13
 i41w==
X-Forwarded-Encrypted: i=1;
 AL+hErGFoDxcc7BSKCimmVtGJQRiiiPFYWzNhqai3MBBKngTIU78hiDhdQGsKMx1kRM6j6RZWeIFeFE=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8kJlNI/zF1GOoxIej8KSpfdP+roNuaYNzzzY1pVSLPf9VyP2U1
 py+1uIB39JcabXRoYzg+l/3fKlnB1tcE2u5gIaPk+ckwHrZbDFPPR4zHkBYLZ2n5Npo=
X-Gm-Gg: AZFdTZdIPAEcDUpF1avffeokP5QtbOIK45kLBZ9yaVCANgFFJoMHuv8SvHKuXm1XYkM
 j9VeUnViKf4U0aY1kZUfx91Q3c0bt/TbCL02JiORdxuaXIWlZuIKCIp8bK1goHW6s1oLRfBwIQw
 /E3byJkOufdpuQlVbNoWEtXFTmW8GmyjoMlKx0baTpdZkj/X2x3OACVdUW5Zrnn+k6dmGmJzc+p
 J1HZb/sontZLGi2wHFscbCHP8ZkMH8OKZaX7530I6fbVOzNVcb0V3OyWfBBHFqobKqXpW4gU+U7
 IGmGViscPbaK2DBlT4NjtoauRO37zlzR/8CNMIwm1RpHYXVlIcaJ6DW0Ag32zjphawUGURn4u0C
 DQIDDFqucOEKyBDoYUpZAEP6Q8Y3pXUSyNEtI+qg52rHzikpzT6IolFx6/pG1++61GP2LwixKKk
 sb2Z5U2N3ud8bIyC2HhgWbghPsnEoUzcN9/n851PHLz1HH4QrzHYEx+Mvqh7RX/D0fjKJbv4g0l
 c1HS7yNuYIMLPz/d+5/FUtVGsrJF3aCRae3EmfUa9/14RNae9p+xhOz0vAFQbCkPLPVo3K69yQU
 +I1mjIujRyxCW9RXmQbR9kKR6a82F19vkv/7t4Ff2oGJgv6yQGPLwXpkd5OSN5vcN27+KqUmlJ2
 9CiU/et+7hIOk0Ny54DAQS6fC7fjoKvVqUhb1fe2+4wYHl1bQMpLlUonkSTGJgdXyMNxzzqBNnv
 RmGnVLiMAF5g==
X-Received: by 2002:a05:600c:4714:b0:4a1:88df:8a2a with SMTP id
 5b1f17b1804b1-4bc06bd5635mr45653345e9.13.1796724318678; 
 Tue, 08 Dec 2026 02:05:18 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-8278-849f-666b-c282.rev.sfr.net.
 [2a02:8434:7c41:c701:8278:849f:666b:c282])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc07e6460asm38636695e9.4.2026.12.08.02.05.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 02:05:18 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Date: Tue, 08 Dec 2026 11:05:48 +0100
Subject: [PATCH] doc: spacemit: k3: clone the k3 branch of OpenSBI
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-doc-k3-fix-opensbi-clone-branch-v1-1-b5d702bb1bab@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXN0QrCMAyF4VcZuTawdtOCryJetGnmopKORkUYe
 3erXn5w+M8KxlXY4NitUPklJkUb3K4DmqNeGCU3g+/9wfk+YC6EtwEneWNZWC0J0r0oY6pRaca
 4H3OIw+R4DNAqS+W2/T2czn/bM12ZHt8sbNsHHTV6DoMAAAA=
X-Change-ID: 20261207-doc-k3-fix-opensbi-clone-branch-a54d7a3f1e47
To: Hung-Chun Tseng <alan.tseng.cs@gmail.com>, E Shattow <e@freeshell.de>, 
 Yixun Lan <dlan@kernel.org>, u-boot-spacemit@groups.io, 
 u-boot@lists.u-boot-project.org
Cc: Eric Chung <eric.chung@riscstar.com>, 
 Huan Zhou <pericycle.cc@gmail.com>, Tom Rini <trini@konsulko.com>, 
 Julien Stephan <jstephan@baylibre.com>
X-Mailer: b4 0.16.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The K3 support in the SpacemiT OpenSBI fork lives on the k3 branch,
while the default master branch only carries K1 code. Following the
current instructions builds an OpenSBI without K3 support.

Clone the k3 branch explicitly.

Fixes: ee7bd2529853 ("doc: spacemit: k3: Add Pico-ITX board")
Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
 doc/board/spacemit/spacemit-pico-itx.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/board/spacemit/spacemit-pico-itx.rst b/doc/board/spacemit/spacemit-pico-itx.rst
index 18d11d6671b..7cbab7156a4 100644
--- a/doc/board/spacemit/spacemit-pico-itx.rst
+++ b/doc/board/spacemit/spacemit-pico-itx.rst
@@ -20,7 +20,7 @@ Tree blob. OpenSBI may be first built as below:
    .. code-block:: console
 
       # Clone OpenSBI fork sources with K3 specific patches
-      git clone https://github.com/spacemit-com/opensbi-upstream opensbi
+      git clone -b k3 https://github.com/spacemit-com/opensbi-upstream opensbi
       cd opensbi
       make PLATFORM=generic
 

---
base-commit: e82ab63cb18f9abefde245ac9757e112749dcabf
change-id: 20261207-doc-k3-fix-opensbi-clone-branch-a54d7a3f1e47

Best regards,
--  
Julien Stephan <jstephan@baylibre.com>

