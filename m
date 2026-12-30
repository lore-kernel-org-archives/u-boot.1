Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 182E8606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 02:57:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Uezs9HFo;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=I9nqOA65
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E9622807E5;
	Wed, 30 Dec 2026 02:57:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZIn_NAAr0eGs; Wed, 30 Dec 2026 02:57:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2A748806B4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798599424;
	b=Rq+x5i3n6HVHSUzuqPoPfEVJ6uUE0BWG6tboLW/3NCp/5DjDBoXjaG/EzoUxSoyzhrKu
	 0Eg8VuTbd/44DkbfsoTCowFi+KCNLfNnZJiEC2TdqdEPwAqMq/GUhvwT83rwnYAjBfeSh
	 hGkUqAY4bDAPMtrFyxRXMuavvMe70QCkm+RfQGaENtl7hqZbYYU9J1oDDrgb9jXPRCKBE
	 3mhe6Mxd7biMJBubBtpqw4DjOEKY8OoKmx3ZXuipEPpJY1KQ2udJq5/AMKCqJ+2QIk0Sh
	 JSynYL0yaw0ZvepIXPDUK3QInZhMhJ+d0qChcAjqrbd1/vfs6zaCm6UqsDhkwXwsEmw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798599424;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=MazF4Scu1rIizTWCeyTpyowWsY7JQKr6csTCKxArhw0=;
	b=N3V4MFPTUClH09XUnXSidiN0HVSi31aahdYK2GRUfDG4gRDmk7U+vhyFg/jS2YNZnrfI
	 J8kp3KKzGKLg3H6LmX21sNZ3hHz5/A+EIPRyhWYDaWfx604OofOC+n+61KYLxzOh7l26x
	 Eg79KH1qXp8VL5fpKfGTYwFPqOxI8slNZayUBeIuu2GUF6ONtEAL/HCSG+GRG2IqWwoIv
	 gFR7ao2Md1QmffnxNQkkoYOBUI2a+vcXjM9jgBztdVHqwCF1UXSFAqAKXskh7KbAv1Rn8
	 6KuDjMKsPYFSfIzACoOl9hwJ2cQFJUrH8pIEFgu8o5XxrKYhOa/RapYzIoKIA5AALGg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798599424;
	bh=MazF4Scu1rIizTWCeyTpyowWsY7JQKr6csTCKxArhw0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Uezs9HFosA2vcutgm6nzgbyPHSyEgkUQSwbDspFKiglzDRcUEA6cEIUW7XcV1ud80
	 iWAbVXmsvojDLY2Ft6Z3tZ1GYAqU5gMCKC4VDpxWvz8ZLPaTGJf5pIvnfAuzrwPqJV
	 vhkCy0t8MC0jzQVUlYHvd6+ZjrNICFYs/aRlAyVor8VeivpkEs5BHjL48hMKazU3Z1
	 Lu++x81OPSsyGOO7CDR9qpMreyHJJNpjvJ7/sWswiNpBvG4SwazAFxRQixutR+8SeS
	 rmLHM7u6Cef0lA9swdsfSsCmIycknI997Qlwl2sRD8ALKyNaOFDoPYlQnLSLVnS5QH
	 SYjhW4o3gxCTA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2A748806B4;
	Wed, 30 Dec 2026 02:57:04 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A05FF1A6
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 02:28:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 85D69401D4
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 02:28:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tmERaq1UJdLl for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 02:28:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 93D8D401A1
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.123;
 helo=smtp-relay-internal-1.canonical.com;
 envelope-from=aristo.chen@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=I9nqOA65
Received: from smtp-relay-internal-1.canonical.com
 (smtp-relay-internal-1.canonical.com [185.125.188.123])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 93D8D401A1
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 02:28:47 +0000 (UTC)
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 4FAF83F6A0
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 02:28:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1798597726;
 bh=MazF4Scu1rIizTWCeyTpyowWsY7JQKr6csTCKxArhw0=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
 MIME-Version;
 b=I9nqOA65fmlG5t0YNM33XBlD0ynV+4U6qinPA7wxuztJ1lMcMErORVv6SV7nOo0BP
 LPzDAEvXbTUAj+JvPij5Gi01BkqOTO74OlP1RNot9+hIUjCofpoZTGoAXsHLPLBt23
 Nb24mHFE0JYNpCKU6JOR4d9Cqm0txtDbw4u8x0zHYK0wMaNfPD7JrniUtbmR4txjBh
 e3zXvXuLkh1KtDoLoGsUYFBfcXih91pXSDjHMLiMfcfPhIPWmOXoxFnXc+4OcTpQ+l
 ruLmQ32VaPk245gIteX/Y3hY8AmPf1uTpwFGeN6V0857UmEzVzgNCOMyFQ8+Lr5W9F
 f3mMBfAIqlHQ6NSnl2QUWIIB3QLxpt9qzuP4Vj+aBSnPci1xI7/DzdQTTWn32/XlyD
 Xm3RwYG15M2rfZQDMEKiG6pxfHbkXoGzqo3Wed99Y4zRXdlNgS0AdG39RtYeqDbjxv
 fxS/UCHX1O1KXGuu7lcvBNAyZzSonlXt9zIBvRkNaHRLJDb6iOgek9Zr5KJtm+F9BO
 C/c6tblzn6opCpP+TZ80+izuzljabaJ4DkwZ6WxsfI1Sb3aU1NpyR7bo0FUUN1Oghf
 qclIxAyJgtMItKEuq8SPWEPXvSHSaAMxYeUwzmeRdVQHOSB5xhfL52wzwgQIgQNEuS
 hQyeFnQiCa9Sxuuv07f0ShOw=
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3bbf7ced1a2so4542081a91.1
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 18:28:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798597725; x=1799202525;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=MazF4Scu1rIizTWCeyTpyowWsY7JQKr6csTCKxArhw0=;
 b=1DPyah9AJ1GbE5/fcST8d0Msm/qPLfbFbPHLW7g42YWidB0RgFGIq84WT2MIb1Y5Of
 lrcJjnqNdQuWjhUggPdaAUXdl9EzEtpLhadLmbCN3jT94/2jJBpUBgnKBNuLKiH8Ambq
 rS584/bhvQXtJbgbAvK0ApAUiu8tRiJmaxrR7uCY8GdE0vf44WhdyDIt7ndTcRkQeeRC
 GP3mvB6guSiA5E+eYkl4lAu4pFc3cIK1N3fG9L9i+zYXDlQ93HzUI8wPDZHiersIQwpr
 AFikxpPU00itp5WD4ZaPnGjxtI38ADpU2jQWU6b5TiVTbljbH7bBb7ZCHs+KOMEQm6oP
 +ZnA==
X-Gm-Message-State: AB4q+uH0CC+066LOQVNHqzDDM6Dxjgjx1P8U1jgl318axHfYxKZhZXXN
 nSlsNOqWMRVwbNQwSp6RSNUXs4YNzXoM1IZMFGyoTPsl8rqTe5LYziUOSFKgKqu76vj9NDcmBjA
 FKXjc5r1VAOOye/0ofHeNXW7HyWLlOdnlBrYY1ARnY2cJm2ak7XQgjcb4nJjT8/R2945HAx1tAS
 3RyxaHECXdRNnYetyToQ==
X-Gm-Gg: AZFdTZd324Lb17LiXnGtN7zce3Mh72YB/dtg146GRbrOkPh8y7PIsNGqT0HYgE5wmAm
 /ekY5N71w76hi1exWkoc58C3zOF6jJ6ucTGRvA4VUGfSVcX7RqpSUmWPvFoEz4ndqF/yWVLCbc5
 03uDAxtygQC0A2gN/UUaFdU1/KO1YRe+V6ae5i8mujCswODvyca+CPIg49uo4SBUIzM0jydUItN
 hAG3kIWk2AqFl5Dzqd13OIRUUlUMd99GR8+9xIN5lMT4P5QcYXXwB8ztF30G+kGBz7Zw4XD5gsK
 PUNoJBQ8IOG94TDS8ay5EUOkESZ/UBMZAoUzAccR2eqLy/T36Z+xTTRUNBfeRlrPDPVTvp5I1V8
 Gb/jH2jLJgjpr801ys5EC537E2cGYV0QHg2jT/TfZTc84uZwzBsJu5g1U6eWK2lMYM0qQVqM6pl
 YCvs/d/TSYpRUfNGnuO+Jl2y4iNaMRbUeS97LX4AjXxQtZQGpwV6v8MXOhzjHV9ljPwvINYaWy6
 K7Em22nLG0kDPANA0Q=
X-Received: by 2002:a17:90a:741:b0:3b9:c8da:d017 with SMTP id
 98e67ed59e1d1-3bceeef754bmr37700a91.24.1798597724737; 
 Tue, 29 Dec 2026 18:28:44 -0800 (PST)
X-Received: by 2002:a17:90a:741:b0:3b9:c8da:d017 with SMTP id
 98e67ed59e1d1-3bceeef754bmr37690a91.24.1798597724137; 
 Tue, 29 Dec 2026 18:28:44 -0800 (PST)
Received: from noble-uboot.tail872496.ts.net
 (2001-b011-3808-dee5-288a-331c-9741-5a56.dynamic-ip6.hinet.net.
 [2001:b011:3808:dee5:288a:331c:9741:5a56])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9ae221f3esm57145197a91.0.2026.12.29.18.28.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 18:28:43 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Marek Vasut <marek.vasut@mailbox.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Patrick Delaunay <patrick.delaunay@foss.st.com>,
 Aristo Chen <aristo.chen@canonical.com>
Subject: [PATCH v1 2/2] lib: optee: select OPTEE_LIB for BOOTM_OPTEE
Date: Wed, 30 Dec 2026 02:25:26 +0000
Message-ID: <20261230022621.1522832-3-aristo.chen@canonical.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230022621.1522832-1-aristo.chen@canonical.com>
References: <20261230022621.1522832-1-aristo.chen@canonical.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 30 Dec 2026 02:57:01 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With CONFIG_BOOTM_OPTEE, do_bootm_tee() calls
optee_verify_bootm_image(). That function is in lib/optee/optee.c, which
is only built with CONFIG_OPTEE_LIB, and CONFIG_BOOTM_OPTEE does not
select that option. It selects CONFIG_OPTEE_IMAGE, and CONFIG_OPTEE_LIB
is only "default y" with that option. A default does not change a value
that a configuration already has.

So when CONFIG_BOOTM_OPTEE is enabled in a .config that has
"# CONFIG_OPTEE_LIB is not set", or in a defconfig file with that line,
the library stays off and the link fails. With mx6qsabrelite_defconfig
and the option enabled through menuconfig or scripts/config:

  arm-linux-gnueabihf-ld: boot/bootm_os.o: in function `do_bootm_tee':
  boot/bootm_os.c:488:(.text.do_bootm_tee+0x14): undefined reference to
  `optee_verify_bootm_image'

A defconfig file that does not mention CONFIG_OPTEE_LIB is not affected:
there the option has no value yet and gets the default.

Select CONFIG_OPTEE_LIB from CONFIG_BOOTM_OPTEE.

Fixes: 51827f9a8be3 ("lib: optee: remove the duplicate CONFIG_OPTEE")
Signed-off-by: Aristo Chen <aristo.chen@canonical.com>
---
 lib/optee/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/optee/Kconfig b/lib/optee/Kconfig
index e0de57e2930..9e43631630a 100644
--- a/lib/optee/Kconfig
+++ b/lib/optee/Kconfig
@@ -43,6 +43,7 @@ config BOOTM_OPTEE
 	depends on LIB_BOOTI || LIB_BOOTM || LIB_BOOTZ
 	select BOOTM_LINUX
 	select OPTEE_IMAGE
+	select OPTEE_LIB
 	help
 	  Select this command to enable chain-loading of a Linux kernel
 	  via an OPTEE firmware.
-- 
2.43.0

