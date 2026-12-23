Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D390F606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 11:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=W9Vdyaay;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=asfLkREy
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 483A980F2C;
	Wed, 23 Dec 2026 11:53:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jJTOkEPWokds; Wed, 23 Dec 2026 11:53:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 872B680F38
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798026810;
	b=nLC4DJrxTCgPDsuiHuyo/cdGgHreCJwFJcykym/3V7WhzBiWdyzGquyeY65st4R5aVSX
	 qprRHQMwTj0hHo3qlAO1xhoGNJcgBQrJKfAnWQ4Z+Ss5y1TUpBhN5pFN+4spuJxx+VGLq
	 r22dGVOmLEw8ia7IV4WorUv1TRIr4ZC2mbyO4z2VwI/XX2U14NXpEV+gfWZeuRtARvYIM
	 xcsHQqg2Q1B6uBSL9bybHzppYegPKeZlskz2u8JZwBk1P7SAGR+XFiEF9ML5o7aMdNC9I
	 HF4g/Cu3A3vrnpwNG2a5AtdB0y09OT1yhJ9kgXmjBjPB8AoaDsTHA3tYFu2mntXowlw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798026810;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=cFhcWwAy0C3QHLjx+jdGvLXvOEVc9+Xo/XEYS9XYs4s=;
	b=G/SCUr4iItQjeeZsnDX7TJlitKUCxTK4AKVJ3Dm4W+ZdqPMdIwS4cxFXxR8EOP8OqXU4
	 ndb3hvHBXXLbm7881kpfxxbCib+HkOkkWKxDhj6D0wZno3dsVs0ICO6DivsQsDbBQWO8m
	 CMW6Dn3EpeEmJDKKl2d8hq1USZ9nIqEAw/LZC5Mvu1nOzEw2nm22o+9wLePa9VJqhr+h8
	 kNbJvnndiZ4JHBlYOAUsIf9ITmrNt79GWXgrJx0Jbox7nnW+gWCEWHaU3qPYimTfqqqp9
	 cf46ztnIFFfR+sFCTzWizEI5oX+a61M4v4yVgWZU9v4/HaYQ1dCyGnSqiro904ONFqQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798026810;
	bh=cFhcWwAy0C3QHLjx+jdGvLXvOEVc9+Xo/XEYS9XYs4s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=W9Vdyaay4E6CD9d0ZU++lLnJzUv2f0ry1dkdkBhCc9HHEpDsAUq+WEeAZGTZC1syH
	 MuUkTVWejSQhE7x1IFvgbttdZe8tS8m205KGLJi731E6o3kuAsGAGMI+pIh6Bc8QSU
	 XY3ZR36t5N5kfSeWk5z3CZ467Zg6v/KOaaxsW8ZEFL546oNwdiUVYsZa3pzcPCs/E+
	 dAU1kgpzIDl12gc7Mtc2tHMz3vrhY8pE2SaPIYEuQjgV/217MID76urNVaCovpacAk
	 heHoXkpJ3y8g3qtWJkObQa/0rxZyS1EziAZL5h2s21S1jMKkcvHeL725VJPuSxqUyn
	 0N2SaEWgpnOzg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 872B680F38;
	Wed, 23 Dec 2026 11:53:30 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id DEF78352
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:53:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C53324060F
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:53:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7-Zuy0V5MJ8M for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 11:53:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CB968405B7
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com;
 envelope-from=alchark@flipper.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=flipper.net
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256
 header.s=google header.b=asfLkREy
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CB968405B7
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:53:25 +0000 (UTC)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bd8154f27bso13703745e9.0
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 03:53:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=flipper.net; s=google; t=1798026804; x=1798631604;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cFhcWwAy0C3QHLjx+jdGvLXvOEVc9+Xo/XEYS9XYs4s=;
 b=asfLkREyIzwo86bigERDqfAHLBMd5G4gkcMu3RtKKgUnub5L5nDnjkpVEG2b3dY3d2
 YFBMXywtIj+NtfmJ0MgeRSH8ONdwcP+uwZSOvxRFIwOaEzvDROWuhGUQG2Hp6KFaF7YH
 /RwKK1+yXxmnGbbZTj3UT0iT4YQD7T6ENNlqQ02gOHxct6Dz8JoMzgXjA/j2NPNLR6cJ
 j8abOjyZ6y/a7DwMoVATSiCD6+IPOuoqcpNN6jJJp0lu+D5Cs49w9G4PETY8LlLLHri4
 8CLBdKm2xd2Ox0C3p+sHWl1ZMa6FmRfgBYk0BBvz99m9mMrRgre3P2TJHfFuk4WayBWS
 HqSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798026804; x=1798631604;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cFhcWwAy0C3QHLjx+jdGvLXvOEVc9+Xo/XEYS9XYs4s=;
 b=STylxmYgp/8a253khAH6DysJ3E25APiBuEWdKAlVNkPFfbUdtf4kUZ2yJUgP2J+3ug
 7oOhAvIq/VMJQt4qxUXCQlKBH1CKOxHYhcmK+qCeJODM1aXSJU9mz08NDzjwp5sgSzNN
 f0q1dLd3xWynpSBflSRbgUG8iYZx13KvGGyzdCeWoVBBzEc2pwiBpyuuCFuzJLxUy/Jf
 3a2cTkSzFUpJ0GvHpgl7Nny6DTze3vYMEBlp+fxk6ci5vUs35BWX6NE/Xgj7+oc9hmED
 OCyt/mZlmB+nKQyvnSG8fFGYE06HQtc0BGeAmqwX1/DCMShJwyJK0z6ROqOn2hfc/k9v
 YR1Q==
X-Forwarded-Encrypted: i=1;
 AL+hErG5fCnK15v68BubwxGlFS4M8ivxsMYKW76/4HfDWgyUx5+sDEq64zrG1rhY5bdsCpbVrfmoD5c=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFb7UVemVLU14PoZFAL7Ii1z8UoK9lLFN4aOtMMl0e2ZWmRVIvW
 rdRkoE2K1uTljKrd03dW3MJBdUhJOzqBwDMJkHz6TOyPMvjq9unjv7nJQx5VX9c2VJg=
X-Gm-Gg: AZFdTZdxfLWWZ/6Y89UV8J8NkUHuHAqyTFko4M373xhZzKvlXRPKRa4VKeHMIvKAsyU
 pVcmYDiqatMoSrq06q+K/jWIkfGca4rxRuT/JZLwow3MWaEtovj8aOKE9GRGdHCI+itdAHivBos
 z7D7mggnV5/kmTtjVdlr4h9yNbDNU1pVU4i474asqUP7CNo7aB1TdLLc6pW7BpiMx8UjD/ZAlYL
 W55U5ND44kOy8klFCCKt4UFxYhf/QXG5bE5tJ+bGkTiiVNebZH2MetTBB79T/PC/Fe3vx2rskvp
 cAXeEFz5GZ5/DnUS+Fe8H8XUcY/4wscMzKezD2/E1WG1UC8zSSWnTvuTHDBsRy/Td6eWkL6+w1N
 VZ7WjfMXctxZ04o4xw02b9Z9e/aJdHrsftou5JwfnK0ARK3J1C70X7evYG057YQnahzQjwPIIlC
 vnTNRNiSrMEmvlos0qMcwS0hFTheDf6+QDv1U7iqkupnxsxH0uRsNbJFIeNoWegNSdWPMEuCymM
 BjK4lClz3spXG7rSmlO1VaUqZRTeuZmapuYd/4py1EyASsnp00JGsy47/IMA7+LhDD5udO84IEe
 IJQMjwLXlubL9xtB55JsQIR6bzI50xuhDjvJ2qTieEVKktu6LUSWpV+QhBmN6ENwDwGSlyIEFSP
 TOHpumm/XtoSY4w9z4Np/aipQH5S1/Lq2IcBBwb8yDBTYCG3W0w==
X-Received: by 2002:a05:600c:4692:b0:4bc:316f:8cac with SMTP id
 5b1f17b1804b1-4bdcf8bd5e4mr105057945e9.5.1798026803638; 
 Wed, 23 Dec 2026 03:53:23 -0800 (PST)
Received: from alchark-surface.localdomain (bba-83-110-133-2.alshamil.net.ae.
 [83.110.133.2]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda46af74bsm264279475e9.2.2026.12.23.03.53.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 03:53:23 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Wed, 23 Dec 2026 15:53:03 +0400
Subject: [PATCH v2 3/3] nvme: Drop late completions of commands that timed out
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-nvme-fixes-v2-3-11f468f7d44c@flipper.net>
References: <20261223-nvme-fixes-v2-0-11f468f7d44c@flipper.net>
In-Reply-To: <20261223-nvme-fixes-v2-0-11f468f7d44c@flipper.net>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Bin Meng <bmeng.cn@gmail.com>, u-boot@lists.u-boot-project.org, 
 Wenbin Song <wenbin.song@nxp.com>
Cc: Tom Rini <trini@konsulko.com>, 
 Prashant Kamble <prashant.kamble223@gmail.com>, Torsten Duwe <duwe@suse.de>, 
 Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2060; i=alchark@flipper.net;
 h=from:subject:message-id; bh=29ikrjTgMebI9vUDj1C2dLfBqf0N6iFJii2CALghuPE=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRrb9P5K62bOGMBu1p56XG/hOmzH85k/Rr3ReCvnaHAy
 XDB9St/dkxkYRDjYrAUU2SZ+22J7VQjvlm7PDy+wsxhZQIZIi3SwAAELAx8uYl5pUY6Rnqm2oZ6
 hkY6xjpGDFycAjDV+gaMDJf/qSavevSZMYpp1vYVYb8ZbzBtKJqy8tP7fyezd+95ukyJkaFJ2iS
 6NvZ9y5kdJnu3/ex4KqlYcWbe7049l7x0R6bTciwA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a command times out, nvme_submit_sync_cmd() returns without
consuming its completion queue entry, so the next command treats the
entry posted when the timed-out one does finish as its own completion.
That command then returns before its own data has arrived, and every
later one stays a completion behind for as long as the queue lives.

On a Rock 5B whose disk is slow to serve its first read, this turns a
failed GPT probe of LBA 0 into a successful DOS probe, which consumes
the late completion of the GPT read and leaves the disk recorded as
having a single whole-disk partition of type 0xee.

Check the command ID of each completion, and consume the entries of
other commands instead of returning them, so a timed-out command no
longer desynchronises the queue.

Fixes: 982388eaa991 ("nvme: Add NVM Express driver support")
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/nvme/nvme.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/nvme.c b/drivers/nvme/nvme.c
index ab6544e09da9..3e793b4be11f 100644
--- a/drivers/nvme/nvme.c
+++ b/drivers/nvme/nvme.c
@@ -210,8 +210,22 @@ static int nvme_submit_sync_cmd(struct nvme_queue *nvmeq,
 
 	for (;;) {
 		status = nvme_read_completion_status(nvmeq, nvmeq->cq_head);
-		if ((status & 0x01) == nvmeq->cq_phase)
-			break;
+		if ((status & 0x01) == nvmeq->cq_phase) {
+			u16 cid = nvmeq->cqes[nvmeq->cq_head].command_id;
+
+			if (cid == cmd->common.command_id)
+				break;
+
+			/*
+			 * A command which timed out earlier has completed
+			 * after all. Consume its entry, so that this command
+			 * does not treat it as its own completion.
+			 */
+			pr_warn("nvme: dropping late completion of cmd %#x\n",
+				cid);
+			nvme_consume_cqe(nvmeq);
+			continue;
+		}
 		if (timeout_us > 0 && (timer_get_us() - start_time)
 		    >= timeout_us) {
 			pr_warn("nvme: cmd %#x timed out\n", cmd->common.command_id);

-- 
2.56.1

