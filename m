Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86539606A320
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 21:32:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KmMQvtaD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XiSUBvfz
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 58F9F81E83;
	Tue,  1 Dec 2026 21:32:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YTDfb9rkTg6K; Tue,  1 Dec 2026 21:32:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 98ED480F38
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796160722;
	b=qrl2lr/Rk3CmJdXk/YTMkBQCGndL5yrXPJ3YNoCGTQIF+53S18n/Jnw/sjT4ipr/18CL
	 H5Eym1n5QSDxGspDe7ihV1hSf42FOlFzOpXozlLJg8HsR0fYoVLVM2ZakkJAhUIQjmA6E
	 TCVIANAbb1h4/SdtlaPTLtrAj/wSoC7Md+SrTTTZLeqk0KrspXAA06Gvi/5V0swouHroL
	 Z+3mRg4FmLFLwkFn3zbI8/zpgXBzgYVR1ZGHX2AlNVQPjIvy6z/yax/lkR9I5ymzG7nEe
	 HIcJyMEkte7tDWYwhiH9Pco9ckLgmc3rY6NFlWtZjA/mVJAcFbIpvUSQjFpOKw84aEQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796160722;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=jQ8tF+xOxCCyQMmmbEdpe1wYEqlzaU5olpKUIVc+6+U=;
	b=fPNj+EF/2kVkeqRfV/flu2CrR3a4ouoGapvqXj6RQngIE7s6Av+w7nKr+Q41HwC3M40M
	 u5m4s5ecXtSYLoYYfcFUFCpk1Cc1F8DEcwyijDvrHRO8P4v6QzRYkYxakso19tOTn1rec
	 Nclu4N9UyR6yMVmq8zph+mhQNWdJ2EOgb3WMIJ5YWjHe9DxnRrh/7U0wdZhMVmaOtB5mG
	 Q6pMOvNBN3HWrbXjtjUGIPDIxJsYprL0nm5HBJA4BEccTAmlENMp+jv0XQzzEWxhD0fxl
	 bq9B2tR0wSNLIqUelSi2JZhR/kPF97S+UhlT2VcxtVJ5zlHqpNAfIMO/N8Jgl5LwviA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796160722;
	bh=jQ8tF+xOxCCyQMmmbEdpe1wYEqlzaU5olpKUIVc+6+U=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=KmMQvtaDdggLdv/ec+fzxIwVYrp9yh/pgRbpKV/3iSovJAVHribbeB7StkcMqEw2F
	 eSLpvKhWG1Ih008oSN5ziSi/pOL9tZVBYRjS+iShooqbq+jbPBKz/gIWTxvVtdQG6n
	 8aaG91R5+eTEpAz0QL6jC20mc9Ofjx8WQth8fIEUEjET9WRWkZHM5zG7C0+8/lLFXV
	 ICbH6lM4Atd5EW3dMGTutXNplNn3kDCkOKrL3V25lDN6g7PGwUhlDHehPz90xkiue/
	 RmWVHW+a4o58dys2Rc62KMuNUHhMmV1gcelj83l5d0sXPMg9tG4gM0cyPCGwLhPQEJ
	 8uSxTZZ2qqjjg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 98ED480F38;
	Tue,  1 Dec 2026 21:32:02 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3C724AFC
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 21:32:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2DD854016B
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 21:32:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GIdASscjTKyx for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 21:32:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D05494008A
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2d; helo=mail-oo1-xc2d.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=XiSUBvfz
Received: from mail-oo1-xc2d.google.com (mail-oo1-xc2d.google.com
 [IPv6:2607:f8b0:4864:20::c2d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D05494008A
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 21:31:59 +0000 (UTC)
Received: by mail-oo1-xc2d.google.com with SMTP id
 006d021491bc7-71ad1db7e31so8150565eaf.1
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 13:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796160718; x=1796765518;
 darn=lists.u-boot-project.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=jQ8tF+xOxCCyQMmmbEdpe1wYEqlzaU5olpKUIVc+6+U=;
 b=XiSUBvfz9ovqTdez2395J+Ey3UYB7Wo7BHxJIcxdikP3lgi9o0OpvweCEgSozlxPef
 NELAYnQY5lfeOZTf/okcTZvHA7yDEusuby+oGEXFOd3rdJt/wtcUfT+oxJgbhDtKAWGh
 Jd6QXmH+M8XmaY0pbTfwrJIqHM1COgnuudeg2NnY/KDBlLd3araR0xqWQhLnsnkUpknM
 GM/63wCVWh85Gb8vRm0Q0Bz3rWl5kk0FXC+SO+1oS0iKvftZXdQ0tpw+MKd5K8QSqO9C
 bXgfsltNebdHJ56O90TsYIL+YCDh4YGZpMSR1pYSFY+A+vxszXiSw5X8OVnRnVdXDvMG
 p8MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796160718; x=1796765518;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=jQ8tF+xOxCCyQMmmbEdpe1wYEqlzaU5olpKUIVc+6+U=;
 b=JZ1sD3UMlWNse/YrhJDGPU7Rq1tBItrlJrq8Y/5z7ueLMcrf2FXa8PB3/RpBLw1SdY
 0f8WoY9GWaNZK5/MX4XcaL3qVym4JWzVtSUCeRrLlzURu75XpvmmD7kFKLsa2Z3QLVXs
 F7UqFgLPgcz5VM/RvUlg+a6nPI61laMNwVHk0ra4F2MzVCgG1tzg8NfbneI/E6ZVo5Mc
 lIgsObJpudcm2vOsh//Gi83u3VavAE/L8hbBvRNhdLj86HaFNQRS0k8SPotfz5H0nx1A
 t1FUpK3qXMuPld1ssLsrhgz2rtR0xeZyocs+CxtL6ziapRRE8aeeYoGpgmjoSOappQ7x
 Q6og==
X-Gm-Message-State: APuU4Z8OOyLhmGhW+BWF5O6BEyjYtAccfbOUYX1HJtppn3Z69bge5Dnb
 PlqWdlG2M41MfgLMQEOCYqDLFRNnDGh6burpw8ofa1WUYIjq6M83Wq8j
X-Gm-Gg: AZFdTZdxnQEr1HGlO4C8y2hDObOL0nKlgkhCmvTDoWk6hwx7CNmFuhhCqEkw+6w0Cdm
 4mB1dLpPUUq624LErZFqU+EFCmpFmOmPl+ZUTuFJ4Rtdk6YPF0kaPqhMQdGokxHAOHZ6aOmHuUP
 +y5n3gwfqoxwtW7D978o9IEp+u9xZZuRGPU3dJ7CB4xkhnpJNGSZP5JVDLk+VRYgzlRPge1/rDW
 rr+y6trnSSZG2Vq743bP/GfWGKJvYzwcEoee07eAbXm7F1gIRRCsszyS28u1bhAIYOaoHQ4AB05
 +vdu6kxDHbCakmYchb6vbWr/H/XnJ1ZHinJehpt4Sb4iyttfR0XrymZeF+NS+aJoa52fbAS6N03
 P1q/dGutIq/D0vqHrpA4KSHAgD/N7+ukbxUclpJJMAz4syD7cOUdVLGDGAoaJaCSybmLHP35Iz/
 MM39swIplQMxx1S11Xf1Pa2ohee3P9d2eJ6X8twN+uwlJOgbV9UIl2mdsq5jtt/TyTsAvgtWPa2
 UCbPHEUZ4xnvOQWuue5Zkf+ajKKfhgLJttN4gBvRfbR6zBP5xrUIs6AlPKnuxZ2rWoszGMsRAXi
 6GBGIKatuFw08zn32ImgE9x2eqb3922bISHzxOIWDlTNAJvVlQhXMubeaw2kSSuyXVQzIPuhOTX
 QxUSX59C1uXP4PE6nCEoPWeQRK9dxgqIC0814xsv1TWlV/8d6Vrdtne9zE8lVrG058JcihxxyH5
 hU90yGJXzR9HQLzRpTvZG25aoiPZfIQVPVtBLYvMlFzKFP7bWhTjAJrITadkDfDm8Z3rBJcIfrQ
 c+a
X-Received: by 2002:a05:6820:811b:b0:71a:f4ed:7022 with SMTP id
 006d021491bc7-71b327963a1mr25845726eaf.52.1796160718018; 
 Tue, 01 Dec 2026 13:31:58 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863168f6d33sm26754465a34.18.2026.12.01.13.31.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 13:31:57 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 01 Dec 2026 14:31:54 -0700
Subject: [PATCH v2] cmd: wget: honor httpdstp for legacy arguments with
 lwIP
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-submit-lwip-wget-httpdstp-v1-v2-1-cc7499d293f1@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NQQ6CMBBFr0K6dgxToA2uvIdhUWCEMSBNW0FDu
 LsFL2DyNy/5//1VeHJMXlySVTia2fP0jCBPiWh68+wIuI0sZCoVoszAv+qRAwwLW1g6CtCHYFs
 fLMwImZZKl2muVJGJqLCO7vw+9Lfqx3H/oCbszr3Rsw+T+xz/M+69P69iEAh1UaLOTV2aazcaH
 s7NNIpq27YvapJvmdoAAAA=
X-Change-ID: 20261123-submit-lwip-wget-httpdstp-v1-372679046653
To: u-boot@lists.u-boot-project.org
Cc: Jerome Forissier <jerome.forissier@arm.com>, 
 Tom Rini <trini@konsulko.com>, Simon Glass <sjg@chromium.org>, 
 Naveen Kumar Chaudhary <naveen.osdev@gmail.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 James Hilliard <james.hilliard1@gmail.com>, Igor Velkov <iav@iav.lv>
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
X-Spam-Status: No, score=-20.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ADI boot scripts set httpdstp to 8000 and use wget to fetch
${serverip}:/fitImage. With lwIP, wget still connects to port 80
because it omits the configured port when building the URL.

Use httpdstp as the default port for [host:]path. Preserve a port
already present in the configured server address. Pass HTTP and HTTPS
arguments unchanged to the URL parser so an unsupported spelling is not
reinterpreted as an HTTP request to a different host.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v2:
- Rebase onto u-boot-net/for-next, including the block-device wget path
  and current lwIP IPv6 tests.
- Link to v1: https://patch.msgid.link/20261123-submit-lwip-wget-httpdstp-v1-v1-1-e1759174ab9a@gmail.com
---
 cmd/lwip/wget.c     | 85 +++++++++++++++++++++++------------------------------
 test/dm/lwip_ipv6.c | 78 +++++++++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 114 insertions(+), 49 deletions(-)

diff --git a/cmd/lwip/wget.c b/cmd/lwip/wget.c
index 63f6cf4bd8f..99e186c5757 100644
--- a/cmd/lwip/wget.c
+++ b/cmd/lwip/wget.c
@@ -135,70 +135,59 @@ static int set_cacert(char * const saddr, char * const ssz)
 }
 #endif
 
+static bool server_has_port(const char *server)
+{
+	if (*server == '[') {
+		const char *end = strchr(server, ']');
+
+		return end && end[1] == ':';
+	}
+
+	return strchr(server, ':');
+}
+
 /*
  * Legacy syntax support
  * Convert [<server_name_or_ip>:]filename into a URL if needed
  */
-static int parse_legacy_arg(char *arg, char *nurl, size_t rem)
+static int parse_legacy_arg(const char *arg, char *nurl, size_t size)
 {
-	char *p = nurl;
-	size_t n;
-	char *col = strchr(arg, ':');
-	char *env;
-	char *server;
-	char *path;
-
-	if (strstr(arg, "http") == arg) {
-		n = snprintf(nurl, rem, "%s", arg);
-		if (n < 0 || n > rem)
-			return -1;
-		return 0;
-	}
+	const char *col = strchr(arg, ':');
+	const char *port, *server, *path;
+	size_t hostlen;
+	unsigned int value;
+	int n;
 
-	n = snprintf(p, rem, "%s", "http://");
-	if (n < 0 || n > rem)
-		return -1;
-	p += n;
-	rem -= n;
+	if (!strncasecmp(arg, "http:", 5) || !strncasecmp(arg, "https:", 6))
+		return strlcpy(nurl, arg, size) >= size ? -ENOSPC : 0;
 
+	port = env_get("httpdstp");
 	if (col) {
-		n = col - arg;
+		hostlen = col - arg;
 		server = arg;
 		path = col + 1;
 	} else {
-		env = env_get("httpserverip");
-		if (!env)
-			env = env_get("serverip");
-		if (!env) {
-			log_err("error: httpserver/serverip has to be set\n");
-			return -1;
+		server = env_get("httpserverip");
+		if (!server)
+			server = env_get("serverip");
+		if (!server) {
+			log_err("error: httpserverip/serverip has to be set\n");
+			return -EINVAL;
 		}
-		n = strlen(env);
-		server = env;
+		hostlen = strlen(server);
 		path = arg;
+		if (server_has_port(server))
+			port = NULL;
 	}
 
-	if (rem < n)
-		return -1;
-	strncpy(p, server, n);
-	p += n;
-	rem -= n;
-	if (rem < 1)
-		return -1;
-	*p = '/';
-	p++;
-	rem--;
-	n = strlen(path);
-	if (rem < n)
-		return -1;
-	strncpy(p, path, n);
-	p += n;
-	rem -= n;
-	if (rem < 1)
-		return -1;
-	*p = '\0';
+	if (port && (net_lwip_parse_decimal(port, strlen(port), U16_MAX, &value) || !value)) {
+		log_err("Invalid httpdstp\n");
+		return -EINVAL;
+	}
 
-	return 0;
+	n = snprintf(nurl, size, "http://%.*s%s%s%s%s", (int)hostlen, server,
+		     port ? ":" : "", port ?: "", *path == '/' ? "" : "/", path);
+	return n < 0 || n >= size ? -ENOSPC : 0;
 }
 
 #if CONFIG_IS_ENABLED(WGET_STREAM)
diff --git a/test/dm/lwip_ipv6.c b/test/dm/lwip_ipv6.c
index 7a48b33dac9..77ae7a302d6 100644
--- a/test/dm/lwip_ipv6.c
+++ b/test/dm/lwip_ipv6.c
@@ -19,6 +19,7 @@
 #include <lwip/priv/nd6_priv.h>
 #include <lwip/prot/icmp6.h>
 #include <lwip/prot/nd6.h>
+#include <lwip/prot/tcp.h>
 #include <lwip/prot/udp.h>
 #include <mapmem.h>
 #include <net.h>
@@ -47,6 +48,7 @@ enum ip6_solmax_test {
 
 struct ip6_test {
 	struct net_lwip_ctx net;
+	unsigned int tx_packets;
 	unsigned int dad;
 	unsigned int neighbors;
 	ip6_addr_t last_neighbor;
@@ -81,6 +83,9 @@ struct ip6_test {
 	u32 lease_valid;
 	unsigned int dhcp_bad;
 	unsigned int http_requests;
+	u16 http_syn_port;
+	struct in_addr http_syn_ip;
+	bool stop_at_http_syn;
 	unsigned int rpc_requests;
 	unsigned int unexpected_umount;
 	unsigned int sntp_requests;
@@ -406,6 +411,18 @@ static int ip6_test_ipv4(struct udevice *dev, void *packet, unsigned int len)
 	if (!sandbox_eth_arp_req_to_reply(dev, packet, len) ||
 	    !sandbox_eth_ping_req_to_reply(dev, packet, len))
 		return 0;
+	if (test->stop_at_http_syn && ntohs(eth->et_protlen) == PROT_IP &&
+	    len >= ETHER_HDR_SIZE + IP_HDR_SIZE + TCP_HLEN &&
+	    ip->ip_hl_v == 0x45 && ip->ip_p == IPPROTO_TCP) {
+		struct tcp_hdr *tcp = packet + ETHER_HDR_SIZE + IP_HDR_SIZE;
+
+		if (TCPH_FLAGS(tcp) & TCP_SYN) {
+			test->http_syn_ip = ip->ip_dst;
+			test->http_syn_port = ntohs(tcp->dest);
+			console_in_puts("\x03");
+		}
+		return 0;
+	}
 	if (ntohs(eth->et_protlen) != PROT_IP || len < ETHER_HDR_SIZE + IP_UDP_HDR_SIZE ||
 	    ip->ip_hl_v != 0x45 || ip->ip_p != IPPROTO_UDP || ntohs(ip->udp_dst) != 53)
 		return 0;
@@ -637,6 +654,7 @@ static int ip6_test_http_reply(struct udevice *dev, struct ip6_hdr *ip)
 	packet[12] = 5 << 4;
 	put_unaligned_be16(32768, packet + 14);
 	if (tcp[13] & 2) {
+		test->http_syn_port = get_unaligned_be16(tcp + 2);
 		put_unaligned_be32(1000, packet + 4);
 		put_unaligned_be32(seq + 1, packet + 8);
 		packet[13] = 0x12;
@@ -766,6 +784,7 @@ static int ip6_test_tx(struct udevice *dev, void *packet, unsigned int len)
 	unsigned int plen;
 	u8 *icmp = (void *)(ip + 1);
 
+	test->tx_packets++;
 	if (len < ETHER_HDR_SIZE)
 		return 0;
 	if (ntohs(eth->et_protlen) != 0x86dd)
@@ -1210,6 +1229,7 @@ static int ip6_test_run(struct unit_test_state *uts,
 		"ncip", "ncip6", "ncinport", "ncoutport", "ntpserverip",
 		"tftpsrcp", "tftpblocksize", "tftpwindowsize", "tftptimeout",
 		"tftptimeoutcountmax",
+		"httpdstp", "httpserverip", "serverip",
 	};
 	struct ip6_test test = {};
 #if CONFIG_IS_ENABLED(WGET)
@@ -1280,8 +1300,21 @@ static int ip6_test_http_ports(struct unit_test_state *uts, struct ip6_test *tes
 		"", "0", "65536", "+8080", "8080junk", "4294975376",
 		"18446744073709559696", "99999999999999999999999999999999",
 	};
+	static const struct {
+		const char *server, *httpdstp, *arg, *host;
+		u16 port;
+		bool dns;
+	} cases[] = {
+		{ "[fe80::2]", NULL, "ipv6.bin", "[fe80::2]", 80, false },
+		{ "[fe80::2]", "8080", "/ipv6.bin", "[fe80::2]", 8080, false },
+		{ "[fe80::2]:8081", "8080", "ipv6.bin", "[fe80::2]", 8081, false },
+		{ "[fe80::3]", "8080", "boot.test:/ipv6.bin", "boot.test", 8080, true },
+		{ "boot.test:8081", "8080", "ipv6.bin", "boot.test", 8081, true },
+		{ "[fe80::3]", "65536", "http://[fe80::2]:8082/ipv6.bin", "[fe80::2]", 8082, false },
+	};
 	struct wget_http_info info = { .method = WGET_HTTP_METHOD_GET };
-	char url[128];
+	char url[128], host[64];
+	unsigned int sent, requests = 1;
 
 	for (unsigned int i = 0; i < ARRAY_SIZE(ports); i++) {
 		snprintf(url, sizeof(url), "http://[fe80::2]:%s/ipv6.bin", ports[i]);
@@ -1292,6 +1325,49 @@ static int ip6_test_http_ports(struct unit_test_state *uts, struct ip6_test *tes
 	test->http_host = "Host: [fe80::2]:8080\r\n";
 	ut_assertok(wget_request(0x2100000, "http://[fe80::2]:0008080/ipv6.bin", &info));
 	ut_asserteq(1, test->http_requests);
+	ut_asserteq(8080, test->http_syn_port);
+	if (!CONFIG_IS_ENABLED(CMD_WGET))
+		return 0;
+
+	ut_assertok(env_set("autostart", "no"));
+	ut_assertok(env_set("ipaddr", NULL));
+	ut_assertok(env_set("dnsip6", "fe80::2"));
+	test->http_target = "GET /ipv6.bin HTTP/";
+	for (unsigned int i = 0; i < ARRAY_SIZE(cases); i++) {
+		if (cases[i].dns && !IS_ENABLED(CONFIG_DNS))
+			continue;
+		ut_assertok(env_set("httpserverip", cases[i].server));
+		ut_assertok(env_set("httpdstp", cases[i].httpdstp));
+		snprintf(host, sizeof(host), "Host: %s:%u\r\n", cases[i].host,
+			 cases[i].port);
+		test->http_host = host;
+		test->http_syn_port = 0;
+		ut_assertok(run_commandf("wget 2100000 %s", cases[i].arg));
+		ut_asserteq(cases[i].port, test->http_syn_port);
+		ut_asserteq(++requests, test->http_requests);
+	}
+	sent = test->tx_packets;
+	ut_assertok(env_set("httpdstp", "65536"));
+	ut_asserteq(CMD_RET_FAILURE, run_command("wget 2100000 /ipv6.bin", 0));
+	ut_asserteq(sent, test->tx_packets);
+	ut_assertok(env_set("httpdstp", "8080"));
+	test->http_host = "Host: https:8080\r\n";
+	ut_asserteq(CMD_RET_FAILURE, run_command("wget 2100000 https:/ipv6.bin", 0));
+	ut_asserteq(sent, test->tx_packets);
+	ut_asserteq(CMD_RET_FAILURE, run_command("wget 2100000 httpS://boot.test/ipv6.bin", 0));
+	ut_asserteq(sent, test->tx_packets);
+
+	/* Stop at the IPv4 SYN once we know which server and port wget used. */
+	ut_assertok(env_set("httpserverip", NULL));
+	ut_assertok(env_set("httpdstp", NULL));
+	ut_assertok(env_set("ipaddr", "192.0.2.1"));
+	ut_assertok(env_set("netmask", "255.255.255.0"));
+	ut_assertok(env_set("serverip", "192.0.2.2"));
+	test->stop_at_http_syn = true;
+	test->http_syn_port = 0;
+	ut_asserteq(CMD_RET_FAILURE, run_command("wget 2100000 /ipv6.bin", 0));
+	ut_asserteq(string_to_ip("192.0.2.2").s_addr, test->http_syn_ip.s_addr);
+	ut_asserteq(80, test->http_syn_port);
 	return 0;
 }
 

---
base-commit: 8aae0c6383a79533b790c25b7a8b0901da6ebd4e
base-tree: https://git.u-boot-project.org/u-boot/custodians/u-boot-net.git for-next
change-id: 20261123-submit-lwip-wget-httpdstp-v1-372679046653

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

