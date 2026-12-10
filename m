Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6AB5606A31D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 13:40:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Ivux/uJ/;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=peTh/50b
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4E86981F2C;
	Thu, 10 Dec 2026 13:40:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4vV1JiHSfhQe; Thu, 10 Dec 2026 13:40:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3DE9481F5C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796910035;
	b=mu1XohynMgdTbAV0gWNl4arRR3oQXEaKgwz5bkYlYV/RvAmz5AyoXa2f+fEH2OfD5n+H
	 7bWpasWgQLI7DXd0BP2/VVlIs+TTHQkmaTSkes+liHg5URfB8KL+sf+jZDBeESJKNO8KY
	 uHH+M+cuDnuUed8yJ8yoUbbOBM6HDvQU+QzMORaHIlfp/kZ8g+jVwVibWwzpRvyKtA8ow
	 twBRjJGn63EN/c6578Vmz5LBiMcIxHJAfQDrjBSF0lFEsVILaj8X7gXEN+zTdvdYKcB4b
	 3qJlH9ZGIYLom2bUbjA8jTWYYR0/+yKMLXk8c5TWhvNo4Lta/DB0icSHr4Wq1uZV3+Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796910035;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=EKxvLF91t+ocntJnZv9Y7WmoQnLu1uXQnw7lW21Tjrw=;
	b=MPFbZ9NXWjmd9pRoIIcsYAS96zmPLjED26sr2MGteNKhKmDp0XwGp/frNHiIeYH33xA7
	 88UaaeqBFTlpaXgY6iYzRoi/LyQnhA2vJLM/wbSO8qaMnBGKmh8asVEUV+vFKv+f7R+E+
	 ccdAepC6cNVeo93emACuKhBqIGg+0ovjrYwjcj4kmzUGfDE1V+q25kb0d8Ytxb9L2o9Z5
	 YSJOYeOvix0v1gZLwWs9v4300Djj6VquzR7UnJqBOOT++Bt5l9X9REaHKWxWYAuax1OdX
	 tTcbcr+GTLouIorlCjv8WhH4+B7m6uFu6XeHOIl1qhfEVJ0573/Y8vn8Ca/zMCijyAg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796910035;
	bh=EKxvLF91t+ocntJnZv9Y7WmoQnLu1uXQnw7lW21Tjrw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Ivux/uJ/8lNUieAE3caeoBvgeWU40poQtT3jGZ/veq5bZ05zKPQERYvyofHNGUfM0
	 Jmks4zlAtYQmVZiXW+ivmirm7qTPfQ6JFme5mZ+QD8aOpC/s2pHslP/4dFqdlII//9
	 95lq5GrrF26om7Ne8nFWcZxTVjQUxYyeTVyuMOmnAskZwNs6IFdN2uWAICo7BvPKZZ
	 sDk35UUXefGpzwmA1C4AtYgA7Z2HaMwp6gs6261r3ICB0w9hsJQRr/a7pbY+1EP1l0
	 nJWTt2c+SewmLZZHkjIkW0FyEXMG/DYUIuPO7l2xRKQRrMBpko8Hpvg7vor6XXVryY
	 7heqoLfhSCiTA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3DE9481F5C;
	Thu, 10 Dec 2026 13:40:35 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4B79F478
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 13:40:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 316BB60833
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 13:40:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mc4Ho4g92AcK for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 13:40:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7C012606A8
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=peTh/50b
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com
 [IPv6:2a00:1450:4864:20::42e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7C012606A8
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 13:40:29 +0000 (UTC)
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-4a5024b3c28so588247f8f.0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 05:40:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796910027; x=1797514827;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EKxvLF91t+ocntJnZv9Y7WmoQnLu1uXQnw7lW21Tjrw=;
 b=peTh/50blWDu1PXtuFjuWYDoTPlFNf501KhbgEuT0p5FWp+moTieO+Ck35sxtWyZKb
 XM4AiisSFezv/OLJDzyM1RlIUtgGNvffQTTyrcb9N8w4JPcOnDxvFRbZuzyf1WvStpLS
 N6YuEtmx61+xPOqKb5hE0VURqBqjJu4NwGbKzTPWackFMOdoagJ6UElCdd23Vd2sN08u
 8N2LDearus2QH7EeyNuuN5X00qhFEl5wPdtijiO8b4LpzrsMJdAehjqCMVMQHtVlmg2J
 Awp9xeCehNstdsLiMwQT8BH3EY1Nl8ZBjHbl/J5HGS3MeVod0tkrovIC8zLSYosk3+Jc
 KwiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796910027; x=1797514827;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EKxvLF91t+ocntJnZv9Y7WmoQnLu1uXQnw7lW21Tjrw=;
 b=yEsE35Pp8hHut3wtHZtw2zG9q3T/AixXtXneCqOA1WxCfBcSWl2go1xxVs8OVWlBfS
 ZTAhUbbtsZ0V6JzrNM7DtZArTt+uliBEUbZE7m0XsVZS6y/YDr6ZIkondxdf2MXZJmMx
 cSiLA/Lqmr3Xw4+23u2ZlpJUtcr2l54sUJsSke7jy0pk9QJjbIEBP/3ncSwHBelQ9ZpS
 MosE/oKM/fHag+vlZP3/h33uLxF35o6t9l37LApSFtfEWZHVG2Xj5QPQ2SMrqLTYXk+/
 eRRI0tY8ltftIMdWirs7OuQ30CCRrb/4/xc9w8MiCOQx8z+1R5rdsOk+OkXDhnP3odPD
 1iWw==
X-Gm-Message-State: AB4q+uEPOaNcL6/n9EEa7ElEcQpVk36PZuJwAlx7DcqMn8det1QJ3r9B
 WR2g04LiB2eE85VePW7J3Ufsu+GS3eRfz7VsXBQ0VXgyXzMhBIQiHX13Su49EXduK3I=
X-Gm-Gg: AZFdTZc7t095QMX2CQZL8sYjJ1GsiodnfFF66KMPGwmbzAtbdoj443I9FiwacCbyCbz
 oPkcnElOhozVQKJdXyJ9KcaGIh6zyYkhbkbDvv6iJkdsAQIm7YCnRPYDh97d0BE6h6h+6FzqCws
 N1UMfhQqguKnIO1lUg9bJDe1QR0BeymUeFsjh4F3fQqKTfLSqjSElz6LrRA17mzuyf4Hog/Z1n6
 rLQ6WDIhZNLWqv7XciJH3Ju2Ycwsu05bOQfToNPBmX4Hi8wcAQObiziQsOzZ0Y7gre36MPTTsiW
 PirLfhQbhbcxugJpGsQ7DESnA1tgaz8f5i2MVFH1kKiCUE0PJBp5on352w5DUPVrorJH0jrghbE
 /yrQwb9IpAvhEHcE5YyKQIIPLkyZcZbBmG7pLVyAx94/Vb7uU2kwq3e1YbpSa9svHHZDsIzi1xY
 fuvT48UC+7dVl0Y+a0xejQWWsZKde2PzdSXaPaoR2wnUWrmZbowW93yTLr4bOAfeC8ATVvn826I
 Yi8dJabSVYESI1lDME4m4yTbDgpnrrri5qkdq01IiWgSLeWAPQIl4NUGLUvudvntR4KQOXKRJx6
 UWOfDairUf3GKTfyvw1gt4ll1YjKiH4uAoRtlaiyDtaxWXXfV6E=
X-Received: by 2002:a05:6000:440c:b0:4ce:6b61:1405 with SMTP id
 ffacd0b85a97d-4e1b7328de2mr3928589f8f.1.1796910027237; 
 Thu, 10 Dec 2026 05:40:27 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029006aa2sm13409243f8f.37.2026.12.10.05.40.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 05:40:26 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Thu, 10 Dec 2026 14:40:01 +0100
Subject: [PATCH 1/4] buildman: drop unreachable code in determine_series()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-remove-patman-v1-1-d1be3b14b16d@baylibre.com>
References: <20261210-remove-patman-v1-0-d1be3b14b16d@baylibre.com>
In-Reply-To: <20261210-remove-patman-v1-0-d1be3b14b16d@baylibre.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Michal Simek <michal.simek@amd.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 James Hilliard <james.hilliard1@gmail.com>, Moteen Shah <m-shah@ti.com>, 
 Anshul Dalal <anshuld@ti.com>, Alexey Charkov <alchark@flipper.net>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Johan Jonker <jbx6244@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Peter Robinson <pbrobinson@gmail.com>, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796910025; l=4029;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=6nLiZ6NZFJLFOhazdEIuV0dZRvz+eVaJSRkdkKM54OQ=;
 b=atCaVXeIN/Qtja6EGC+51964nAHe19vPnNKufivNDskX7AQBoqHcpLAs79dlItRbUdV1ms1B9
 dmBDksU+lUtChcGVPb7VSYtQrtmrUNPPCE6WhQ/aOnW1wj5IVjVs6A/
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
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

count_commits() never returns -1, so the 'count == -1' branch is dead.
Remove it, along with the has_range value only it used.

Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 tools/buildman/control.py | 35 ++++++-----------------------------
 1 file changed, 6 insertions(+), 29 deletions(-)

diff --git a/tools/buildman/control.py b/tools/buildman/control.py
index 4dedd333551b..d8f64833c496 100644
--- a/tools/buildman/control.py
+++ b/tools/buildman/control.py
@@ -220,17 +220,13 @@ def count_commits(branch, count, col, git_dir):
         git_dir (str): Git directory to use, e.g. './.git'
 
     Returns:
-        tuple:
-            Number of commits being built
-            True if the 'branch' string contains a range rather than a simple
-                name
+        int: Number of commits being built
     """
-    has_range = branch and '..' in branch
     if count == -1:
         if not branch:
             count = 1
         else:
-            if has_range:
+            if '..' in branch:
                 count, msg = gitutil.count_commits_in_range(git_dir, branch)
             else:
                 count, msg = gitutil.count_commits_in_branch(git_dir, branch)
@@ -247,7 +243,7 @@ def count_commits(branch, count, col, git_dir):
         msg = (f"No commits found to process in branch '{branch}': "
                "set branch's upstream or use -c flag")
         sys.exit(col.build(col.RED, msg))
-    return count, has_range
+    return count
 
 
 def determine_series(selected, col, git_dir, count, branch, work_in_output):
@@ -268,12 +264,6 @@ def determine_series(selected, col, git_dir, count, branch, work_in_output):
     Returns:
         Series: Series to build, or None for none
 
-    Read the metadata from the commits. First look at the upstream commit,
-    then the ones in the branch. We would like to do something like
-    upstream/master~..branch but that isn't possible if upstream/master is
-    a merge commit (it will list all the commits that form part of the
-    merge)
-
     Conflicting tags are not a problem for buildman, since it does not use
     them. For example, Series-version is not useful for buildman. On the
     other hand conflicting tags will cause an error. So allow later tags
@@ -283,7 +273,7 @@ def determine_series(selected, col, git_dir, count, branch, work_in_output):
     # Work out how many commits to build. We want to build everything on the
     # branch. We also build the upstream commit as a control so we can see
     # problems introduced by the first commit on the branch.
-    count, has_range = count_commits(branch, count, col, git_dir)
+    count = count_commits(branch, count, col, git_dir)
     if work_in_output:
         if len(selected) != 1:
             sys.exit(col.build(col.RED,
@@ -293,21 +283,8 @@ def determine_series(selected, col, git_dir, count, branch, work_in_output):
                                '-w can only be used with a single commit'))
 
     if branch:
-        if count == -1:
-            if has_range:
-                range_expr = branch
-            else:
-                range_expr = gitutil.get_range_in_branch(git_dir, branch)
-            upstream_commit = gitutil.get_upstream(git_dir, branch)
-            series = patchstream.get_metadata_for_list(upstream_commit,
-                git_dir, 1, series=None, allow_overwrite=True)
-
-            series = patchstream.get_metadata_for_list(range_expr,
-                    git_dir, None, series, allow_overwrite=True)
-        else:
-            # Honour the count
-            series = patchstream.get_metadata_for_list(branch,
-                    git_dir, count, series=None, allow_overwrite=True)
+        series = patchstream.get_metadata_for_list(branch,
+                git_dir, count, series=None, allow_overwrite=True)
 
         # Number the commits for test purposes
         for i, commit in enumerate(series.commits):

-- 
2.34.1

