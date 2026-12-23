Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83A20606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 23:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rIyigdju;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dIF1fNuL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4BA4E60B0C;
	Wed, 23 Dec 2026 23:48:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4JYbB717RXA0; Wed, 23 Dec 2026 23:48:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org AF71560BC4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798069718;
	b=jOAquZ/Zzo39pNwxbUHGHuQ57W7riaOH/mpu7s5sGyEPsyXkiH/uELfF0ruWgGC8/10O
	 rTvHeFg8dxfXDzKrc+m0J/GK0B1ECmV5dwWil+zQkQ5wJWJFGsFc3y7rhtU/dmHpzQhGV
	 klFEewNS6AgAM39nOMzellOHk5Dxzv45tBOZquAOn2UDETraWHmfoh34D5Hh9rJ8/VdBZ
	 DbXZolUwzuNUY15ZDDTfApHEtIOt+0kWJLZ0Ow6cML0bvvNq7WwCNbZ9Z7jSREPPUmbou
	 CwfIxy8gMjfgJoDIVPcWNz94cekWSYR1d3Jzx/Oja+zCE4au2Hj6dK95Ib5Z2CJj5lg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798069718;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=wiFqWHv7TQ2tc9nWydmygU0SqKojVwdD1WccMgCkg60=;
	b=eEZLrlj5KyzgRDNBoVTmalAmPXOJyJOvN5XNsqFp+08hrbgCS4rzD17lq+bpqSt0ZzuK
	 5VvyQgCRNNObVfaFarfgpY93/uYRJwjJ2f+NsFvUv4qUVnCOwebPw7VyC7imCoXKxODMU
	 KZ2Z721v+akxjOl02KS4dpAQmf4sTlZo8D4OxCWbz5BrQpI3pIQdlhG+LSnEXGnGAvJum
	 USeQoRCx00dKok9Pmi9bn9HeqhB3BT3Q95wNiq586YsIUi7Wz5Xop/8cMhX/2bch3M0zU
	 IOsvd0ug24xk3IuSxgGnxykhU3GLCwMSjUhAn8FvcSdNQWMlaSXFEbt6Q10qGYWx4jg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798069718;
	bh=wiFqWHv7TQ2tc9nWydmygU0SqKojVwdD1WccMgCkg60=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=rIyigdju4S79i1YEk8PeRL31w4CB1Dvc+AtZp9hVnvfxt4o0qAS5IzcrmvGiWpjvh
	 SSFQrPAdxGPljxNE8YKz4zPW0iV8/2HqS+Rbml2Vi10VpOcHu8qbVPXu+bHH+wwQm3
	 WR9wiHvqIp0yl/QNcohTnwr2voqadj/vpxSvXzs1/DAV3DACqkEEaCT7y7w9/vkLwE
	 XC0qc+vVDvf9A8XjTJoVaM9zzSK1lrD+DyKqTEYspI9E202XxQpyxO7+CaJWkh+Dd4
	 Q7O48ULmkSSquX/6vpuu+QufBTDRieDBPC/HOKhn3w5I0whh6ys8rz2WU7vIUAdIJG
	 DAYB/e5jOTvOQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AF71560BC4;
	Wed, 23 Dec 2026 23:48:38 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4FE561A6
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:48:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 51B3C80FA2
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:48:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BGYVyFAg1E-q for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 23:48:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8B23380FA4
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=devnull+iav.iav.lv@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=dIF1fNuL
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8B23380FA4
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:48:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4BF3A44207;
 Wed, 23 Dec 2026 23:48:23 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id F16CC1F000DD;
 Wed, 23 Dec 2026 23:48:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798069703;
 bh=wiFqWHv7TQ2tc9nWydmygU0SqKojVwdD1WccMgCkg60=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=dIF1fNuLb9VxqD8Q3Qjjy1kw4PlbgKw4SK4yjy1sC3RRu/AM0cgoqvYkp/Ugio00g
 2ZcQcV8V/K4D1CC8edOBC3G+qayldZjj75gmWQLRPmzNpzU1DmxuffVEEtY8dRalzA
 ZqtmozeOd0xCM925vuKnFrM18NLnOQdYQWpQt89GOvJs9HhpLtptyno0Oec2qPlJty
 sjIuBKp6cT/HwBBWgquLPEepcXRZy6RE9MYyGiqr11l3Al+iVrNy182A/PMd6EYYoi
 TthemDufPgipeQY/W3sV93S1bO9zh2DlVW8xodxWScMhDy6HaCW48No3jGESMbYlj5
 oTSMCHm0kl6kw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 8048457227;
 Wed, 23 Dec 2026 23:48:21 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Wed, 23 Dec 2026 23:48:11 +0000
Subject: [PATCH 7/8] scsi: sandbox: support writes and 16-byte commands
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-scsi-above-2tib-v1-7-9d4eb81deb03@iav.lv>
References: <20261223-scsi-above-2tib-v1-0-9d4eb81deb03@iav.lv>
In-Reply-To: <20261223-scsi-above-2tib-v1-0-9d4eb81deb03@iav.lv>
To: Tom Rini <trini@konsulko.com>, 
 Mark Langsdorf <mark.langsdorf@gmail.com>, Andre Przywara <osp@andrep.de>, 
 u-boot@lists.u-boot-project.org, Gabe Black <gabeblack@chromium.org>, 
 Hung-Te Lin <hungte@chromium.org>, 
 Varadarajan Narayanan <quic_varada@quicinc.com>, 
 Kyungmin Park <kyungmin.park@samsung.com>, 
 Piotr Wilczek <p.wilczek@samsung.com>
Cc: Aswin Murugan <aswin.murugan@oss.qualcomm.com>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, 
 Alexey Charkov <alchark@flipper.net>, 
 =?utf-8?q?=C5=81ukasz_Majewski?= <l.majewski@samsung.com>, 
 Peng Fan <peng.fan@nxp.com>, Casey Connolly <casey.connolly@linaro.org>, 
 Denis Mukhin <dmukhin@ford.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Ricardo Pardini <ricardo@pardini.net>, Shi Liang <dolphine1209@gmail.com>, 
 Urvashi Sharma <urvashi.sharma@oss.qualcomm.com>, Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5125; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=QKIEVK5rDrCN3ObUqbVPuSzb9PQOuJ5v9EuOB2rTzAY=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNk6sQeXf24yXXyaZyvT1os+vKcVuAwPaM3S9r32fJL2A
 5YpdnvmdpSyMIhxMciKKbJMOKRxK2PJ1b/+HuYPYOawMoEMYeDiFICJ3GJl+Gdp//uKxKnOQJFj
 m666fPKWjt+83LHzlqXUJC/bV09P7r3G8E/dzJH1/gV7PvWIBxmrHt59vF13s+ZB8+vBHS7/3D9
 8W8QIAA==
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Content-Transfer-Encoding: 7bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: iav@iav.lv
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Igor Velkov <iav@iav.lv>

The sandbox SCSI driver returns an error for a write, although the emulator
already decodes WRITE(10). Write the data to the backing file, and close
the file when the device is removed.

Add READ(16), WRITE(16) and READ CAPACITY(16) to the emulator, so that a
disk with more than 2^32 blocks can be tested.

Signed-off-by: Igor Velkov <iav@iav.lv>
---
 drivers/scsi/sandbox_scsi.c | 18 ++++++++++++++++--
 drivers/scsi/scsi_emul.c    | 35 ++++++++++++++++++++++++++++++-----
 include/scsi_emul.h         |  2 +-
 3 files changed, 47 insertions(+), 8 deletions(-)

diff --git a/drivers/scsi/sandbox_scsi.c b/drivers/scsi/sandbox_scsi.c
index 5f0b01d86d5..b48de0a1531 100644
--- a/drivers/scsi/sandbox_scsi.c
+++ b/drivers/scsi/sandbox_scsi.c
@@ -49,7 +49,7 @@ static int sandbox_scsi_exec(struct udevice *dev, struct scsi_cmd *req)
 	} else if (ret == SCSI_EMUL_DO_READ && priv->fd != -1) {
 		long bytes_read;
 
-		log_debug("read %x %x\n", info->seek_block, info->read_len);
+		log_debug("read %llx %x\n", info->seek_block, info->read_len);
 		os_lseek(priv->fd, info->seek_block * info->block_size,
 			 OS_SEEK_SET);
 		bytes_read = os_read(priv->fd, req->pdata, info->buff_used);
@@ -57,6 +57,16 @@ static int sandbox_scsi_exec(struct udevice *dev, struct scsi_cmd *req)
 			return bytes_read;
 		if (bytes_read != info->buff_used)
 			return -EIO;
+	} else if (ret == SCSI_EMUL_DO_WRITE && priv->fd != -1) {
+		long bytes_written;
+
+		log_debug("write %llx %x\n", info->seek_block, info->write_len);
+		if (os_lseek(priv->fd, info->seek_block * info->block_size,
+			     OS_SEEK_SET) < 0)
+			return -EIO;
+		bytes_written = os_write(priv->fd, req->pdata, info->buff_used);
+		if (bytes_written != info->buff_used)
+			return -EIO;
 	} else if (!ret) {
 		req->pdata = info->buff;
 		info->phase = SCSIPH_STATUS;
@@ -104,7 +114,9 @@ static int sandbox_scsi_probe(struct udevice *dev)
 	info->block_size = SANDBOX_SCSI_BLOCK_LEN;
 
 	if (priv->pathname) {
-		priv->fd = os_open(priv->pathname, OS_O_RDONLY);
+		priv->fd = os_open(priv->pathname, OS_O_RDWR);
+		if (priv->fd == -1)
+			priv->fd = os_open(priv->pathname, OS_O_RDONLY);
 		if (priv->fd != -1) {
 			ret = os_get_filesize(priv->pathname, &info->file_size);
 			if (ret)
@@ -123,6 +135,8 @@ static int sandbox_scsi_remove(struct udevice *dev)
 	struct sandbox_scsi_priv *priv = dev_get_priv(dev);
 	struct scsi_emul_info *info = &priv->eminfo;
 
+	if (priv->fd != -1)
+		os_close(priv->fd);
 	free(info->buff);
 
 	return 0;
diff --git a/drivers/scsi/scsi_emul.c b/drivers/scsi/scsi_emul.c
index d1bb926b713..17c48095208 100644
--- a/drivers/scsi/scsi_emul.c
+++ b/drivers/scsi/scsi_emul.c
@@ -15,6 +15,7 @@
 #include <log.h>
 #include <scsi.h>
 #include <scsi_emul.h>
+#include <asm/unaligned.h>
 
 int sb_scsi_emul_command(struct scsi_emul_info *info,
 			 const struct scsi_cmd *req, int len)
@@ -41,17 +42,29 @@ int sb_scsi_emul_command(struct scsi_emul_info *info,
 		break;
 	case SCSI_RD_CAPAC: {
 		struct scsi_read_capacity_resp *resp = (void *)info->buff;
-		uint blocks;
+		u64 last = 0;
 
 		if (info->file_size)
-			blocks = info->file_size / info->block_size - 1;
-		else
-			blocks = 0;
-		resp->last_block_addr = cpu_to_be32(blocks);
+			last = info->file_size / info->block_size - 1;
+		resp->last_block_addr = cpu_to_be32(min_t(u64, last, U32_MAX));
 		resp->block_len = cpu_to_be32(info->block_size);
 		info->buff_used = sizeof(*resp);
 		break;
 	}
+	case SCSI_RD_CAPAC16: {
+		u8 resp[16] = {};
+
+		if (info->file_size)
+			put_unaligned_be64(info->file_size / info->block_size - 1,
+					   resp);
+		put_unaligned_be32(info->block_size, &resp[8]);
+
+		info->alloc_len = get_unaligned_be32(&req->cmd[10]);
+		info->buff_used = min_t(uint, info->alloc_len, sizeof(resp));
+		memset(info->buff, '\0', sizeof(resp));
+		memcpy(info->buff, resp, info->buff_used);
+		break;
+	}
 	case SCSI_READ10: {
 		const struct scsi_read10_req *read_req = (void *)req;
 
@@ -70,6 +83,18 @@ int sb_scsi_emul_command(struct scsi_emul_info *info,
 		ret = SCSI_EMUL_DO_WRITE;
 		break;
 	}
+	case SCSI_READ16:
+		info->seek_block = get_unaligned_be64(&req->cmd[2]);
+		info->read_len = get_unaligned_be32(&req->cmd[10]);
+		info->buff_used = info->read_len * info->block_size;
+		ret = SCSI_EMUL_DO_READ;
+		break;
+	case SCSI_WRITE16:
+		info->seek_block = get_unaligned_be64(&req->cmd[2]);
+		info->write_len = get_unaligned_be32(&req->cmd[10]);
+		info->buff_used = info->write_len * info->block_size;
+		ret = SCSI_EMUL_DO_WRITE;
+		break;
 	default:
 		debug("Command not supported: %x\n", req->cmd[0]);
 		ret = -EPROTONOSUPPORT;
diff --git a/include/scsi_emul.h b/include/scsi_emul.h
index d439f7c00c2..f48c39a10d6 100644
--- a/include/scsi_emul.h
+++ b/include/scsi_emul.h
@@ -35,7 +35,7 @@ struct scsi_emul_info {
 	const char *product;
 	int block_size;
 	loff_t file_size;
-	int seek_block;
+	u64 seek_block;
 
 	/* state maintained by the emulator: */
 	enum scsi_cmd_phase phase;

-- 
2.53.0


