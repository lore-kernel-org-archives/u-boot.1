Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2502F606A322
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 10:27:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=d4ZXAPQw;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=i6c+D/Sw
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D442E409C8;
	Wed,  2 Dec 2026 10:27:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c2mIMDtskBiP; Wed,  2 Dec 2026 10:27:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F2C0E409B9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796207266;
	b=QGt2nlvxRdOh59UXf0R9TOyvuxjinkHcmBdquZodypmIc8kYaoyMFIb04fGFRzVjwHl2
	 E/3I5R7VfLxUCqO+5wzEC1T6DZqiYlSgcIuMNlblqh6oNVYycapaEZ2SGpQzHyL9+GBy+
	 6kvFRVeA3gGdQsPEDo83Qyi/3UU67V0FxcSpGoNTnRqmQZeJ+esK2QyCcyDBXnDz0nHsp
	 tyK8AuUKlHog46joZ1aO3aYY7JEzAaPoSAqtOnYRM3ECZh6GbEiLL3sF2fS4WoWVbiqGB
	 4E4DmCaBfAxwW/BpEFg01JS5ldPixBtk/eYRsyv4HobXIZtZ2aMhrAr5QJ1f2f80ZMg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796207266;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=8WCpex+dmQFPopCYF/D/Xdmg9WbaWfoQwH+UHaCfYFM=;
	b=RiA1F+uCqgd2LYOXY60SsimgSuennNJ8rO2zQryhlboaHF9DtqtTFZmsna5bzUiLkUJD
	 HG5q2yBSSYRAvCmnrZ0roCESVg7ejChevTK7ymLEWWPscHkbeFsIFJFEWkl3tPXiPTkYQ
	 l6GUmezXOq/N1Ii6e4hAoX2zLDuuNJDDryvI6MJyI8AJETOZoRp0S//U9SNpb7oDex2N3
	 jqpsHFZ/3z7k20oq9iex6YtDiJD+yvQq6GYGt2GPHRHqGXU2b6gw6LfhAm9z/yySKVnk+
	 WsPxYJx3XsHiSSRnvTf91On0+6NmvWqnjnZVRmOtJpA2oKYA8dpM6pCadIfpbUcpseQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796207266;
	bh=8WCpex+dmQFPopCYF/D/Xdmg9WbaWfoQwH+UHaCfYFM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=d4ZXAPQwfRe48Z+zvZ7HXx3dsjlfACLFcUFCWpWaAsVzL/IeyP+Bp/fUJoHcoeMYb
	 GIp2phsOTdLIFCB2gvpK9Wv1E5htZkwur44zb4oXFG4YwSLlaPmancntmUWGwjF3hg
	 OMPWgwpFxy25uZk/JcWlYD/1thKnAayEgwAi80Rk21P9gt1rquyMgdg7Em05etKeY4
	 yKdpwwYnSQOkb/FKlJCJ+M3FVLvQs0QyPX9jDq59Wr48qywv6NgSlXwENhFrEw1yJa
	 AaQOjU7yrlC9JFJ1xFp3Htzm9+w+zb19IHIjVUtFUlTox6ep3bUG0Us3rcJaA8Cf0w
	 ysqDP6HWeyvPg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F2C0E409B9;
	Wed,  2 Dec 2026 10:27:45 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2D735325
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:27:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1F2E540466
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:27:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uV85qqh9M1P2 for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 10:27:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2C6C040179
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=i6c+D/Sw
Received: from mail-wm1-x336.google.com (mail-wm1-x336.google.com
 [IPv6:2a00:1450:4864:20::336])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2C6C040179
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:27:41 +0000 (UTC)
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bb5b8ef642so106183625e9.1
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 02:27:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796207260; x=1796812060;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8WCpex+dmQFPopCYF/D/Xdmg9WbaWfoQwH+UHaCfYFM=;
 b=i6c+D/SwYX+Aq7rTDkEIosvSnOczWnTtAMuHlWH2O/GHPsk+R8zx+YMfPzc/1i7rAB
 /GcqBjDDITnaTQY7DZm9GwSgXXeZAuUOUL0MiXTUpzP6VBIimaVElW5rICnrPu7wyY2l
 4THRhRr2ouLSkQQB25cbSjasjIBoovjC+JE5M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796207260; x=1796812060;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8WCpex+dmQFPopCYF/D/Xdmg9WbaWfoQwH+UHaCfYFM=;
 b=mXAPY/Q6IjXqY2krvB3BEIher9vlM+XNyL+zWcWzdUsbCM7tqDUc6AmR/MT6axGv5a
 cKZEG9pIwnwSqFtdTpkyyrUN2WsMQExv03MNcBdWjWc1FiSOOhipSoyiKrq1Oys/862c
 qNLu609M33QJsu4stzlT/rCPmzoAbUS/1U6h5uxQGnLtWN4IQE2UQ+ryqehoyxPl/Bzh
 ppw5vhVcOMoiKpwPYU2AnSvMkjCbK2LdBCB3RfbnR5jEJh5DqaS+UlGbfoL2ROhTUNFK
 cHHv6kPY+k7KUzYB6fP8DwJ2X9CxP0FNWSF2Ogei8Ko+JVMfw+uNl7P1vRgEcwuBdFyU
 OK0w==
X-Gm-Message-State: APuU4Z8d1y5+uUlDHFeyLeEI4zjgFPWCzjKAmkd0myB2i6Hrr92lu5iA
 Hod+RgIoUnjCzemi8XerCf32KHA/3qvqvVca5GT6j4LdgP22Zpi0DrefKLpQhxuTWatH9IRDemr
 RrpbE
X-Gm-Gg: AZFdTZcQOayVzBzJztUaboaj2vDUBVT13zuzkX3yssxvJRppmnPMalummXbqiicnf0K
 Kv6w2otNHcjR/MprLK0camRe//hnhjv25yD6IIyrxq29gIkP0k6YiwvnrCxUnrI3joHLRWkx9FH
 Y56skP+yEmvDoFU0XDWYnjCvm/Wf7JMAe390a0a18UwCgltCzloxtnepImyNPDiBq2780ZmECVA
 j2jWUpKL3NckWPvk/EwVrTavgJn4VE/oNyxxyGIo4Fsd1fGM4cIGs5XY6WShu4wKI1H+RGERG+q
 HQS8wYfcS8aKHK60ou6T+8Do/InfeJ0xcdiBeJIL5gK6jSd1vAciKUJ0/cXoi3RImg2wNvOkpQr
 gTmyqOrPGhuxvjtJ/s2UGHPFhGEwfIN1ffRrPjN7pUGYJhuAEFbckOKlkxACL3zgKIQ7U9ZB0lG
 bjn20HEKHrI9FIIB79w6CWiO9ZATuS8l2InRD/vhXOaBm/TJIPyx/jDm7Jt7ibgVpUE2SOwANYB
 K/ExND5rmn1D5ahZrN62s1TMg1nWxQOWeyk2JTp29ar26978ni9mn8RyWrH+/6pjAseroOJiMDx
 dnOmEI0NIbyDcQw24MnnWvbNq4ZG3Mp0KlKFH1lnTQ/Tx/OwQQptjWKNJ6tms/iXO9POkk/KXT0
 MTTrTd2GLzdkKGiglvvIB
X-Received: by 2002:a05:600c:8b11:b0:4a1:dda8:eb73 with SMTP id
 5b1f17b1804b1-4bb8881c630mr828694475e9.27.1796207259945; 
 Wed, 02 Dec 2026 02:27:39 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbbaeb1e4csm366823865e9.13.2026.12.02.02.27.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 02:27:38 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: Heiko Schocher <hs@nabladev.com>, linux-amarula@amarulasolutions.com,
 Peng Fan <peng.fan@nxp.com>, simon.holesch@bshg.com,
 Marek Vasut <marek.vasut+renesas@mailbox.org>, Valeriy.Yatsenko@bshg.com,
 Leonhard Hesse <leonhard.hesse@bshg.com>, michael@amarulasolutions.com,
 Miquel Raynal <miquel.raynal@bootlin.com>, Ye Li <ye.li@nxp.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Anatolij Gustschin <ag.dev.uboot@gmail.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v3 09/26] video: bridge: Add check_timing interface
Date: Wed,  2 Dec 2026 11:26:20 +0100
Message-ID: <20261202102716.572884-10-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202102716.572884-1-dario.binacchi@amarulasolutions.com>
References: <20261202102716.572884-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michael Trimarchi <michael@amarulasolutions.com>

Add new interface check_timing to video bridge uclass. For bridge device
who may update timing needs to implement the callback. So host device can
sync the timing with the bridge.

Signed-off-by: Ye Li <ye.li@nxp.com>
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

(no changes since v1)

 drivers/video/bridge/video-bridge-uclass.c | 10 ++++++++++
 include/video_bridge.h                     | 20 ++++++++++++++++++++
 2 files changed, 30 insertions(+)

diff --git a/drivers/video/bridge/video-bridge-uclass.c b/drivers/video/bridge/video-bridge-uclass.c
index 1b8aa12b9e88..599090141e4d 100644
--- a/drivers/video/bridge/video-bridge-uclass.c
+++ b/drivers/video/bridge/video-bridge-uclass.c
@@ -59,6 +59,16 @@ int video_bridge_check_attached(struct udevice *dev)
 	return ops->check_attached(dev);
 }
 
+int video_bridge_check_timing(struct udevice *dev, struct display_timing *timing)
+{
+	struct video_bridge_ops *ops = video_bridge_get_ops(dev);
+
+	if (ops->check_timing)
+		return ops->check_timing(dev, timing);
+
+	return 0;
+}
+
 int video_bridge_read_edid(struct udevice *dev, u8 *buf, int buf_size)
 {
 	struct video_bridge_ops *ops = video_bridge_get_ops(dev);
diff --git a/include/video_bridge.h b/include/video_bridge.h
index 00e9804565c2..132de740706c 100644
--- a/include/video_bridge.h
+++ b/include/video_bridge.h
@@ -44,6 +44,17 @@ struct video_bridge_ops {
 	 */
 	int (*check_attached)(struct udevice *dev);
 
+	/**
+	 * check_timing() - check if the timing need update after the bridge device attached
+	 *
+	 * This method is optional - if not provided then return 0
+	 *
+	 * @dev:	Device to check
+	 * @active:	The timing to be checked and updated
+	 * Return: 0 if OK, -ve on error
+	 */
+	int (*check_timing)(struct udevice *dev, struct display_timing *timing);
+
 	/**
 	 * set_backlight() - Set the backlight brightness
 	 *
@@ -112,6 +123,15 @@ int video_bridge_set_active(struct udevice *dev, bool active);
  */
 int video_bridge_check_attached(struct udevice *dev);
 
+/**
+ * check_timing() - check if the timing need update after the bridge device attached
+ *
+ * @dev:	Device to check
+ * @active:	The timing to be checked and updated
+ * Return: 0 if OK, -ve on error
+ */
+int video_bridge_check_timing(struct udevice *dev, struct display_timing *timing);
+
 /**
  * video_bridge_get_display_timing() - Get display timings from bridge.
  *
-- 
2.43.0

