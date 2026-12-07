Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC002606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 16:55:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=v9dTZwmm;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=rgMm22gU
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C9C1840756;
	Mon,  7 Dec 2026 16:55:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Tu6jVJAwhoTv; Mon,  7 Dec 2026 16:55:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0570240754
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796662518;
	b=LSJ4D7QUEo+hdfWy8QEyjNdd1HLmGB/LXlm8rbvVp0lWvTzQ4lzs4/cgHwkydNDoa2+W
	 MWcVCkqi5RnDyz5D7YxnhZEvXFlD5YLEvhbhdDEzbznLzS7cTi/9k4bU5R9EdNRaMUqU1
	 TZLGDCe36IpEXzrZTmMTVXRNhKAZxsWbI3DcgDq+fu3QiOk+llLBQhfheab1b6IE68ks9
	 XAU+DEPS3yGsOqQ8szy+vSNUx6mPPxPaMyXxbXx7AK55vchKHX4G2Ce0tN37/z2T830FJ
	 noh4JQLtiVnManxWlSscmYTE+2vWECvfuf7T53tKeYK26mMIefseWogdBU1QlRPwAgw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796662518;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=YSD9g6FFXv0vRxyn/97d+a5eAOdcqaL2sKElpiqE8M8=;
	b=J3xUBJU/muNWLe2CoK8Ld31DYZEEYoXy3mEluWihOUZx5OD87WbfC59ogJpCu49W/ACd
	 1YucXMrArIC518+a5QOrFNDSf7EIwjHCMp6BX10CUIv8un1AUfJaC1JNEl3CIDDSceqRc
	 /fNO8SPT/MOkhf3Uj2dM9z1y+DTrX8GKkGgASwqkvVLah9m5j/0s7LeOCRxLTVibIq+mT
	 yEt3V01BH8Asz2nSfMO2hZrWb6NyR3n6QfKprEpbx8Ie6oRDJV2mBc3z+149k5I32D0Hp
	 f0f61NTNHTDY63dr34zvaCuPseItPQg/Mvyzfu2L0IT66mNiK9g2346dU+B0TemTyVg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796662518;
	bh=YSD9g6FFXv0vRxyn/97d+a5eAOdcqaL2sKElpiqE8M8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=v9dTZwmmRVg/0vXf92k37WhMiHE9AthqqLVZ319UxFxyDRqJrQFRTgPBThygUqUAH
	 j3M0V3QDwKC+yNwo5nYC6DMbCwrnveoVgO4D8BMzqYdGeKjKwngXPt0lBhuuxb2oNO
	 1F/yBVcEGJggbxZ3d0CDNeWPdG1/FspE/80UpLZYu02v8s3mgvNP0MtrEPbbzGpRNK
	 cv37De7Wep8NuQZi+IUhPSTvVT/vRa288nAuAwqOvoCLUTVyDwyZTlyy7WJUyg6VIi
	 rs0cDzqIs471660uUSJjWJf95NjgTRzd1EY8HFcBozgmPtEpAHiSGMXIgsLsSKlLpf
	 VGNqnaSoai4xg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0570240754;
	Mon,  7 Dec 2026 16:55:18 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C981DB6C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AFDAC80EF9
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p0B4Y3Z5YXJ1 for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 16:55:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CCE2880F4C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=rgMm22gU
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com
 [IPv6:2a00:1450:4864:20::42b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CCE2880F4C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:12 +0000 (UTC)
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58cfeso2981845f8f.3
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 08:55:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796662511; x=1797267311;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YSD9g6FFXv0vRxyn/97d+a5eAOdcqaL2sKElpiqE8M8=;
 b=rgMm22gUUnkZ0dKRW3SwMUqFPz1e5iczt+YXbBnP8yIaoylKWtpWCAF2GgUSmoH6dz
 SCvdtxJ23WrM34QSBFVawqrLfzwW9hewPTcAVybq068ZKR22Z9h6gcKWvrt5hbz9axLc
 mxCmq4S00hDdqAdBEkkrIsm7KrDvnXAsnUNf0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796662511; x=1797267311;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YSD9g6FFXv0vRxyn/97d+a5eAOdcqaL2sKElpiqE8M8=;
 b=kj7I6JbVpDC6WV3sA7ZBp8RCFQkZB1LFjtptqKuhBLZXcH74P/vSsy9H3pEgmM6/Wy
 yZA+VG5ghkeXM7uxxGPtlmYw18ElaAKYXtbaDa0D69RkqW5xssFTK1rdTQF8zQvnKjYA
 SLMxSXVRNBXhIcPVIY9/NQza5TmdWxitnNcELc1eVrosfSK2eLfpqlfGdK5QFzgYY9Y1
 STlAxzPlNttlmH+T5nLUcwQDiJtgnVl57+yX7k4zu2Tgg1rkbgsrVp+JY9IGF1s00E2n
 GMa//UvkcqKFkc5ReBGW0aCgamI1vPqiWgf9faNExNj4xQniRxYfXSuGbBGUlWuUukUI
 CIYw==
X-Gm-Message-State: AB4q+uGS9r+Of2WfTrzKRcECE1L+3iXSzkGzEO4OVOs0KBx2rS1+Opql
 Z9slFSGXizpgY6iXZmuuLNSOpse0e06JWUNk0melVjhEMp0aFq1ys9yaQF8bLrJIOnurloK4upb
 EzR4A
X-Gm-Gg: AZFdTZcmxGvvErQUKI1Vb38XPpMgiytDTICENoWaixRUVcSYSjEfPEdufXXtGMSfrmL
 dVHNRi95QZEA19r7HkdBDoCMttFSxIaUaAVPCHe5DSvQYlnrdMsT2sTwKAdsjuuqNgbduDObJxp
 zeXBJWTBgsG5sPB4CLr8HwgWuk7PAE/rK7psGr6A9fiz7+6Vk8Nbac+hMyKLyRR8lUSRzXAjT1l
 /FBlUgEuK3vhjH9Ih8p1b0JeQLkSfJ6jjtAiYsZd9bnS9LQOvYP8NzwXPHU+mY4wPBCu4qoWY1V
 U80ghlC6Kuh4dw9/pZLoQv4jlU5qD7B/ceeqEWXuK41UO/UU1ysB82crUnlF22+teo+J+8Mw6no
 uTbAfHjnVetZtj14l4RgKIXhlkn2HweQUmMtWdK3WrmQjFiv3G07ANuctv0hldjAtffoi3hHW4V
 r9L0jr8/2zMh59rWOBLZOz4NmrnxQueSQ5dRcZ9aMu1UAuQuaiqLPiuJFWC50qDPcbEhtNXCkSC
 3of1Xf4v52C/lg9LEIXgP/iIuq8biOHSDl7vZCkxQGV2KLtONdkvXMwGDmNBAB5hm2sVloKumJp
 T1E5vIY//0AfHuyyHDnFtZ6+05Ag6RnWpEopSie7SXONODglTE0hGHVuPXihn4U4XPIlq71TeXY
 U19SUfi+VzLsSj1wHZeeKrFe3RcLfES8Mvc5MhEESz2B3rWP6bT/wvcXesgBNetz4kxdHIvmxVy
 GbD6Fz1wmFzNUjZGfOnXNQMRwfDg==
X-Received: by 2002:a05:6000:470c:b0:4a3:8b21:51c1 with SMTP id
 ffacd0b85a97d-4d1ec44abc7mr21982123f8f.53.1796662510700; 
 Mon, 07 Dec 2026 08:55:10 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4dbf82ff3adsm4717316f8f.19.2026.12.07.08.55.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:55:10 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: simon.holesch@bshg.com, Fabio Estevam <festevam@gmail.com>,
 linux-amarula@amarulasolutions.com, michael@amarulasolutions.com,
 Ye Li <ye.li@nxp.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Anatolij Gustschin <ag.dev.uboot@gmail.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v4 03/12] video: dsi_host: add disable host interface
Date: Mon,  7 Dec 2026 17:54:50 +0100
Message-ID: <20261207165503.1402830-4-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207165503.1402830-1-dario.binacchi@amarulasolutions.com>
References: <20261207165503.1402830-1-dario.binacchi@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michael Trimarchi <michael@amarulasolutions.com>

Current operations structure has provided disable callback, but
there is no API from dsi_host uclass to use it.

Add this disable host interface, so that dsi bridge can call it
to disable host

Signed-off-by: Ye Li <ye.li@nxp.com>
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

(no changes since v1)

 drivers/video/dsi-host-uclass.c | 10 ++++++++++
 include/dsi_host.h              |  8 ++++++++
 2 files changed, 18 insertions(+)

diff --git a/drivers/video/dsi-host-uclass.c b/drivers/video/dsi-host-uclass.c
index fde275ad7e2e..745991f8dd94 100644
--- a/drivers/video/dsi-host-uclass.c
+++ b/drivers/video/dsi-host-uclass.c
@@ -34,6 +34,16 @@ int dsi_host_enable(struct udevice *dev)
 	return ops->enable(dev);
 }
 
+int dsi_host_disable(struct udevice *dev)
+{
+	struct dsi_host_ops *ops = dsi_host_get_ops(dev);
+
+	if (!ops->disable)
+		return -ENOSYS;
+
+	return ops->disable(dev);
+}
+
 UCLASS_DRIVER(dsi_host) = {
 	.id		= UCLASS_DSI_HOST,
 	.name		= "dsi_host",
diff --git a/include/dsi_host.h b/include/dsi_host.h
index 83f8839db68d..5873ab698d9e 100644
--- a/include/dsi_host.h
+++ b/include/dsi_host.h
@@ -70,4 +70,12 @@ int dsi_host_init(struct udevice *dev,
  */
 int dsi_host_enable(struct udevice *dev);
 
+/**
+ * dsi_host_disable
+ *
+ * @dev:	dsi host device
+ * @return 0 if OK, -ve on error
+ */
+int dsi_host_disable(struct udevice *dev);
+
 #endif
-- 
2.43.0

