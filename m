Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF09606A323
	for <u-boot@archiver.kernel.org>; Sun, 29 Nov 2026 03:45:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YpMp9G0t;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bxEtmrew
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F10466061D;
	Sun, 29 Nov 2026 03:45:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5lhGAW9qLSUw; Sun, 29 Nov 2026 03:45:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5283E60619
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795923947;
	b=qBF+MtbTMnAjrLSAG7YwlrQx8LLJlX2tIg1DwRHdC8NI+X+SW7hTDCa6LU4ajzjxjdhz
	 mmOuHGQELfEgqVuiCMJUj9sQm8lXbcYJ0Px88aMq+eCSkAv2N14ehaZuUGdlUjnQTUUyG
	 L5PL2C4ZLJBsbxwWH8WqPtvZkkI93NYa1t5vQv/nBtOQmj1WwePB4Q6uZ+qnK0QqOWEz+
	 W/wnZB1upwHuW/O6DCQiN+owzDNnRPsPeRpwUMB3yEbG73FlGNf/W5iXQTGksxBhE6mRt
	 qAgWiCcdDhJ1f2OOZdoRNhGJ8Pimq5RfzK+peGxWb1Sg8sLIdNk4zhe4dIxjpfsqsHg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795923947;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=UuKZkFWQ1SWdSaugHYXzETVL+gB2UMAb+LmZOZ5uI5I=;
	b=QEwsdE4bP2yKMZyAF4ASvFVubYrt6fA2qiaihU0DWqWBY8TC1Lgx/6h4Q1m6hKMRmCkg
	 4oZ9R+qadn5IOtX6talC8DQyrwpBrVKC+KATbBaHqle0zQp8mkdQZqv8Er3aus2jtBd60
	 SbnghUWInxA7Ome4zAc53l+sTWMUpfq6ox29zF6Amqeo8WsIjSgGokHTPcEQZtqIXmHHA
	 YlxcQvzp2AGNn7hkVKL6+F8q4KY1M23RhuTWqO+et4WYpiC6dDxgF/oKZyWnZql1nirWs
	 6eb9ewD6oTgA0/5WZHDHEqoMG88L1ozUCYuo5kn1fudWisq3ADcaJFwf7RPa0R6tXag==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795923947;
	bh=UuKZkFWQ1SWdSaugHYXzETVL+gB2UMAb+LmZOZ5uI5I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YpMp9G0tT72TV2hloADRoDh4X9UQ0Ie1rWUPrNmb2YbWMIQBpEF/kg/XDbbreKEog
	 HBGOpDcilPKk8ACfu66OfPR85hMDMZnO1Urt5HEDU3h5nNzaVuys8KG6g/aaZUcuHh
	 c+Y74DlnbA+mQYiRJVh4We6Vpop9/nm1m8c2M1lcHgwOwDqKlkeF1gjd9H1ogSZtAR
	 6TC2BfF8jsaw/5R+N1Oj0Xaqq49OBxlt/dp2k3rksirl1TMeXMIbMuHe2XypoLXfMn
	 uSeifPbcwFhE0ErjZuXwOdtCLdeAm4cGSxd3OFPZ3jvnWkj5g1j0zomP0QJ6Q40+MB
	 LdUtypFWO01Ww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5283E60619;
	Sun, 29 Nov 2026 03:45:47 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 34DA426D
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 03:45:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1A40D40095
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 03:45:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k11m_f0lucsI for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 03:45:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 56FAB4005B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::35"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::35; helo=mail-oa1-x35.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=bxEtmrew
Received: from mail-oa1-x35.google.com (mail-oa1-x35.google.com
 [IPv6:2001:4860:4864:20::35])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 56FAB4005B
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 03:45:41 +0000 (UTC)
Received: by mail-oa1-x35.google.com with SMTP id
 586e51a60fabf-4b8587b395aso5309787fac.3
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 19:45:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795923941; x=1796528741;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UuKZkFWQ1SWdSaugHYXzETVL+gB2UMAb+LmZOZ5uI5I=;
 b=bxEtmrew43uPHKbSWlLGo8jpXtuPp8f2JPhRhc0f6E0jkzYipgQcLDJYDWWFncmPTw
 sCDYAq/7obghfM2EQytH8fx4xwkmENZLPIHQjEGL1FGxcuUQVzxf5F4zDztowlyB6n14
 ZjfmCr2T00TMuvbyuQU/BYKlC0/vs/K7t92id0FXBwv9vFznAdjgmC6MqIyJdseRAZCQ
 luN5LcMpqz99sV3NJLassH5sIplP6WCAGCavmXptp5nY1rNPiqx4m19bJG5eYTaHfRfa
 2cRlsMSRxLOsKUgIiA5gkBp2RUiIPczc2R/UvmCQk63XJn2RmtHimbdobGMXXVG+bg/l
 Hq9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795923941; x=1796528741;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UuKZkFWQ1SWdSaugHYXzETVL+gB2UMAb+LmZOZ5uI5I=;
 b=ZII8yOMkkrztmQHG+wxoRfNQbZuaZrVaxbv8RkWSKpYHrknhEl6POW3HgFl9dkeOAz
 qnSn0GvSSJMMMo9uIa/vrM9kqCT3PohjoICMDoulg0B8JvsKLUxFhpS4PZhnRdncHG2j
 UwZKp2hf2qIsfQaSSnnsOr/wQIKVA/VExw8carw4rGamLsx8Z2sKFVnLsO9VLx3S7bLc
 N5iVZrH4ZFcMIIc3EAi16Ty4A5bVHAyp3rjo/7M0h3BBjiBemmw/TJ+UN7dSFdsjwHlF
 GZCtkv/zZX69s3BDPD0wZip7rKGOErYnhDAa4alrzhsP0Jjj6xwhrNtxSHf0MPZrZYbq
 CZaQ==
X-Gm-Message-State: APuU4Z9Dbv4+OefR5cm62zi+c7RWFo3lPRK1qmtiWwqMgaBnFyWyZy/T
 xdN5wAQmo+caCPBK1zR1DjKU9NjkcH/lG53I8BLo/ys1iPtw+AsZIMmp
X-Gm-Gg: AZFdTZeUtrJsLYSCzGaNugQJfrHWGoJdaktZfYxZvLB1Z0sQyuR0IMeHxmI6RcCz9jr
 E+AQ7ajhXfFcyVJDSo/c0pqIs9F9J25wL5XSiN/d+LM3tsP2z8+pLJQwtDqgcGNx3p+BDOQ2CqQ
 k1NF9EE044QKALr60F4f+RzmbMm+w1sS3TT6SPLsoha1gTTRXAn+3CiAHG/9N7LXyeTLfpIlyb+
 4EvdPBTjWUz+S1D808u9sOV15cupTMI5GSxOMjLfv+Qk2+9NlvWZXk/m7NecX34RK6wEoqd7ZNv
 2BThfpTXfQSP80SXd+JGZcYAg2HLF84ZtYOixD8urfMyic1XpOY8wzmQeEm+8AvVtajndqxcJme
 U7X3WTqkJtkTbzm/cmUm+7w3XeCDqAuQvSZV6fSsVjNZYcPYH4jM2fMTjVlSakMf062+iC+wboP
 QRAu9ob9DIfIAvMCe3t9/hKG5PJRSiw0TvUVkOsSHinMonsoGy65mjvOejxxLk+qz0KTngzI9J4
 KjnCWIaanIuM2wQIoaBsw6krbPDLfWu23xRKxDx5ieqEubeCvUGVxQJ3MoWMlgPYt7dg6Cat6WH
 dY7Xi7nrU8fXr2uwWRdPdV0Ek/dqWrhacvt3d27tcHQTVIiguAaNua2II1H2bVkvmfSJCJzoME4
 nwA4r1cOXfGhiiY06iwblb5Ud2zZBa8XxLPxlMKyVYjxTtA+SwvqQp8CkIeBWamh085tC87oheY
 tonrx2Z+3ojscgMlM2jXOfnIvXndJZH25K7a4gLGu/+QCinNv2A7MQB38=
X-Received: by 2002:a05:6870:2f06:b0:485:d31b:7767 with SMTP id
 586e51a60fabf-4bc84244afbmr27472959fac.37.1795923940877; 
 Sat, 28 Nov 2026 19:45:40 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc60491337sm24750719fac.12.2026.11.28.19.45.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 19:45:40 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 28 Nov 2026 20:45:36 -0700
Subject: [PATCH v2 2/2] net: make default address settings available with lwIP
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-submit-lwip-net-env-defaults-v1-v2-2-261261830f2c@gmail.com>
References: <20261128-submit-lwip-net-env-defaults-v1-v2-0-261261830f2c@gmail.com>
In-Reply-To: <20261128-submit-lwip-net-env-defaults-v1-v2-0-261261830f2c@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Jerome Forissier <jerome.forissier@arm.com>, 
 Tom Rini <trini@konsulko.com>, Simon Glass <sjg@chromium.org>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Switching a board to lwIP drops its configured ipaddr, netmask,
gatewayip, serverip and rootpath from the default environment.
include/env_default.h already emits these variables for either stack,
but Kconfig hides the corresponding options behind NET_LEGACY.

Keep these options under NET so board configurations can supply the
same defaults with either stack.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 net/Kconfig | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/Kconfig b/net/Kconfig
index 65cac974eb1..61e47838dbd 100644
--- a/net/Kconfig
+++ b/net/Kconfig
@@ -175,8 +175,6 @@ config BOOTP_MAX_ROOT_PATH_LEN
 	help
 	  Maximum root path size, including the terminating NUL byte.
 
-if NET_LEGACY
-
 config USE_GATEWAYIP
 	bool "Set a default 'gatewayip' value in the environment"
 	help
@@ -229,6 +227,8 @@ config SERVERIP
 	string "Value of the default 'serverip' value in the environment"
 	depends on USE_SERVERIP
 
+if NET_LEGACY
+
 config PROT_TCP
 	bool "TCP stack"
 	help

-- 
2.53.0

