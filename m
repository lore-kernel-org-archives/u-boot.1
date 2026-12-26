Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B78606A31A
	for <u-boot@archiver.kernel.org>; Sat, 26 Dec 2026 19:04:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jItQmemi;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bYmcnMbK
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C7CD440A93;
	Sat, 26 Dec 2026 19:04:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L8f9MGUof40M; Sat, 26 Dec 2026 19:04:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0496E406BE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798311897;
	b=RgfnKfjDnKNJQNei+OiMsrXCChoEZwP5r0DC/1OqoSxehJKYCD8Mz+GwdpKu0INwPvTG
	 u3khjW2TtfxCo4WzyyAsPzo49ELlYcp/iE78N3tWGcBTpp0Z/D6AC2+iSeMj5MJ1SpN8s
	 qjjsNyEQ7yeqyqSDmin6o7nyO7rxuyvgWoDpNCt7HBJh4JXgulKRJlTPhP8HAivGcuOlU
	 Okh6gXB5cHNxtKKInnqNTikQuXFJIa1pQxZdn4/yPnTQfxLQwJMk0xGJhpc3VnRBz2uQN
	 BSLoiCel1pAPWXnxPn9eCPIDhaWBG4+gIibhFM8yoodtwwUvt3jf1IPHnZLQhE36/EA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798311897;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned:X-Virus-Status:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=esamIntVgTFMCb06kBpLKziF6W+JA9pkTChLdalgqhc=;
	b=S3LXowzoMr1FTGoJ+LQn9ZeQz5qyC8MJshpjH4OHrhJIwRJM/aojxbgONAxmcmJE5ptt
	 8gYPoKfLUvbWqa3dq7eMhDDD2u1trux3VgNbdceZneUCR7NS0jLgca5fS8l6mBnsqCs15
	 0qN4fUjTGtMlRxxLjzeYzzKGy+naJZ2Y/dKnZd97YFh/Bc/2B8vT5VReuCr8axa0a8t3V
	 i4JfFM0EMING9dDJvWGFmJ/fwuucHoHX0f/SXYHO28MZamGwxt5/JsH+e01ATvnIyXnsi
	 TSq5GZCGBU3QCzzJWgmgiKgUWodfTbYjnfJ2XTIc1uBn3OOs3dW07tR8yW2H1KfOX8g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	spf=fail smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bYmcnMbK;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798311897;
	bh=esamIntVgTFMCb06kBpLKziF6W+JA9pkTChLdalgqhc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jItQmemiIHGPIIYR3ntHgwRcxuMIP+XYY3OCiPdKmR41pkvyRpGz4v+fI4gtADI9G
	 3TdpiMgWpF8Y78sFF5yFjdW65N0h+2WLOmq0eu+xLC1l5RlLzbUQHxWyLVQ3IODn3w
	 kfSKgX3JNRy0lLFk3tVxytaAV7IEwF0CkOcyMaucEmfPuyIXPnHvHY3LByiV9DjH9E
	 dO31clIn0gnuIf0YFYQKmCAY4x+ssfLxAN//6IY2aEVdXoV9mtxd5+2YvghG5pz7Ae
	 smT8TVmLlm8DicATLM+2ymXKJKcRnqX5rtiXhBeo89uaGdIhjc8bb3Mvf27JRIPUhy
	 hccUJqYEY3Ulw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0496E406BE;
	Sat, 26 Dec 2026 19:04:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id CF9E9D1
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 19:04:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C0336406BE
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 19:04:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 93awvDCgmusc for <u-boot@lists.u-boot-project.org>;
 Sat, 26 Dec 2026 19:04:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 7FCC54063E
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=prasanth.padarthi10@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; spf=fail smtp.mailfrom=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=bYmcnMbK
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7FCC54063E
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 19:04:54 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 2C3EE847E7; Sat, 26 Dec 2026 20:04:52 +0100 (CET)
Received: from mail-dy1-x1330.google.com (mail-dy1-x1330.google.com
 [IPv6:2607:f8b0:4864:20::1330])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id ED4C3847E6
 for <u-boot@lists.denx.de>; Sat, 26 Dec 2026 20:04:44 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=prasanth.padarthi10@gmail.com
Received: by mail-dy1-x1330.google.com with SMTP id
 5a478bee46e88-38aa42d64daso6933944eec.0
 for <u-boot@lists.denx.de>; Sat, 26 Dec 2026 11:04:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798311883; x=1798916683; darn=lists.denx.de;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=esamIntVgTFMCb06kBpLKziF6W+JA9pkTChLdalgqhc=;
 b=bYmcnMbKKuEIgfrQy5av6RDaBO8ytydRkyHdpGYx7075XGwJYYK0iao+DS9IR6vCME
 oO1GsygvZKqzUnlbC4VD3Y2xrJVK87uCLnzr7K6A78qKQsQSrVCrco9C3uxdX/KuuVnn
 au2x600qhwKcwaudmEYzkc61P9EwAUKMNMSFT+U1fnrWl9N/IBAxhCNw+JTWMJxye28J
 6cDvTS617Ly1ZQjlwqfMiWIHnc6hFWT3eYdZNEAipm5qbnaR09AiIVAhz+DmKCKh/KQ+
 yjvcu6zf3lnJVDlKaNkGuxhhCiPkD3/mlRS1fH73MiJwiL8CgNLmrk4UDwJaG33s16Vo
 67Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798311883; x=1798916683;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=esamIntVgTFMCb06kBpLKziF6W+JA9pkTChLdalgqhc=;
 b=jdi0HbKQceoGXupgI7im6KP2xlp6aPur8UvT85pnJt3KSFFXSbinUDhjTbD4dr8QNN
 2fyxpwreH4Txk8DDrKPC1R94osFjcnCNjAK62ixOpUxNOxlEJAoyHreSAv7H7WNJWLG2
 zYYPjbC7z+NggXJGS077NznR87WiUVTZWbK1jxjLRpOk2xYjcwWDsMO1sEE/eDJL31vh
 OoEw45BK26yvbF9tzSUc4oBFtsUyAmp/KCa4RtW5IsRKSkFzv6vWGHW2T4JU+biYHBXg
 lG+5U4pmtk+4sD092KiVbaFdJfjgYuu7QH4v4HdiiAyPZG4Hr78l88oEkmdmydFvSjWl
 P9KQ==
X-Gm-Message-State: AB4q+uG8Wl84N0gdcVnZil++B83h6Nu04AwgNgXSPXjA0pwb8GjlXdgl
 2hB3nhUOrpoVXHWLqs2Lw1U+qCwea3lIVAb+d2MnapeMHse37OmV7iAbw7pVIg==
X-Gm-Gg: AZFdTZf0aTSpvcklfgxSB3H4k9UuQQOYrGKdGgN5lCoaEeYXzIX/M/7BnAsxyHTm97u
 2rngKjF8RVUgf/9xEQ1R56FgGucMy7PDbRVb/oT1ofuQt8Sur7tFCHboQoU+6If0qfu8rn6UL2n
 Dqa+/im0hfLeez+luFmhaU905isu74weHDZdHryRefNemSOig8sVHeEsoZ9vujKJp0iwIlsrPhm
 NXWRiniIZN4gOrhMneFJ9lAivCpuEN3HgO76tH2lgEclnCaptM34PMQfadNSja3/iIYd2mzQWC6
 F36OTwZqav/51Ba9gZ3dC1gpxMHtsLTuCVZKEifKhhsCUtsSYFfjK1iwzGYr79cTs3Q9Wul55GU
 pF+hdR55aArPrXVovXeBIb2kLGZtTssV40Rj2fFSG+nsJUH2rF6hxRB//YSL9tGyZ0vaE9TLWzG
 mnbliSu7ARgCEL+2EeURXGOzCZztRAir1BeuP8UFwowcnb3S04baOmQ/NrcJvq415nWrBcjsgRV
 WcUOjErUYKcKGpkSwuWlXx1QDVoojtESdMmUho+Korcbji11yr0vyHBQXmH6Kr3dDnH8ylR3Xst
 nkvoyeZ1qcO54dDf/mli3mAxMBW1Yb/RJINhveBFpUaaUdCBLui0dUtuqdNPHJgbow==
X-Received: by 2002:a05:7300:4315:b0:387:db0:ed7d with SMTP id
 5a478bee46e88-38b1835871emr22607736eec.15.1798311882807; 
 Sat, 26 Dec 2026 11:04:42 -0800 (PST)
Received: from debian.prasanth ([103.177.82.98])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c160189a4csm67367006c88.13.2026.12.26.11.04.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 11:04:42 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: u-boot@lists.denx.de
Cc: trini@konsulko.com, ilias.apalodimas@linaro.org, ryan_chen@aspeedtech.com,
 chiawei_wang@aspeedtech.com, BMC-SW@aspeedtech.com, joel@jms.id.au,
 Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Subject: [PATCH 1/4] spl: fit: do not ignore FDT load errors for loadables
Date: Sun, 27 Dec 2026 00:33:17 +0530
Message-ID: <20261226190320.179319-2-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261226190320.179319-1-prasanth.padarthi10@gmail.com>
References: <20261226190320.179319-1-prasanth.padarthi10@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_FAIL,SPF_HELO_NONE,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the "firmware" image takes a device tree, spl_load_simple_fit()
stops if spl_fit_append_fdt() fails, except for a U-Boot image, which
may embed its own device tree. The same call for a loadable ignores the
result for every OS type.

A loadable such as an OP-TEE or Linux image whose configured FDT fails
to load or to verify is then handed off without a device tree, and
spl_image->fdt_addr is still updated from image_info.fdt_addr, which the
failed call did not set.

Apply the firmware path's rule to loadables: return the error unless the
loadable is a U-Boot image.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 common/spl/spl_fit.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/common/spl/spl_fit.c b/common/spl/spl_fit.c
index 46ebcabe56a..8bf2ab723b5 100644
--- a/common/spl/spl_fit.c
+++ b/common/spl/spl_fit.c
@@ -904,7 +904,10 @@ int spl_load_simple_fit(struct spl_image_info *spl_image,
 			debug("Loadable is %s\n", genimg_get_os_name(os_type));
 
 		if (os_takes_devicetree(os_type)) {
-			spl_fit_append_fdt(&image_info, info, offset, &ctx);
+			ret = spl_fit_append_fdt(&image_info, info, offset,
+						 &ctx);
+			if (ret < 0 && os_type != IH_OS_U_BOOT)
+				return ret;
 			spl_image->fdt_addr = image_info.fdt_addr;
 		}
 
-- 
2.47.3

